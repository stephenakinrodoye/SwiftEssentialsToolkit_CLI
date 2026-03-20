import Foundation

// MARK: - Menu Display
@MainActor
func showMenu() {
  print("""

  === Swift Essentials Toolkit ===
  1. Optionals Demo
  2. To-Do List (Arrays)
  3. Movie Ratings (Dictionaries)
  4. Grocery Sets (Sets)
  5. FizzBuzz Challenge (Loops)
  6. String Slicing
  7. Bean Sifter (Functions)
  8. Exit

  Enter your choice:
  """)
}

// MARK: - 1. Optionals Demo
@MainActor
func runOptionalsDemo() {
  print("\nEnter your nickname (or leave blank):")
  let input = readLine()
  let nickname: String? = (input?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false)
  ? input?.trimmingCharacters(in: .whitespacesAndNewlines)
  : nil

  print("Welcome, \(nickname ?? "Guest")")

  print("Force unwrapping (may crash if nil)...")
  if let name = nickname {
    print("Forced nickname: \(name)")
  } else {
    print("Cannot unwrap nil!")
  }
}

// MARK: - 2. Arrays Demo
var tasks: [String] = []

@MainActor
func runArrayDemo() {
  while true {
    print("""

    -- To-Do List --
    1. Add Task
    2. Remove Task
    3. Show Tasks
    4. Reverse Tasks
    5. Back to Main Menu
    """)

    switch readLine() {
    case "1":
      print("Enter new task:")
      if let task = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines),
        !task.isEmpty {
        tasks.append(task)
        print("Task added.")
      } else {
        print("Task cannot be empty.")
      }

    case "2":
      if tasks.isEmpty {
        print("No tasks to remove.")
        continue
      }

      print("Current Tasks:")
      for (i, task) in tasks.enumerated() {
        print("\(i + 1). \(task)")
      }

      print("Enter task number to remove:")
      if let input = readLine(), let i = Int(input), i > 0, i <= tasks.count {
        let removedTask = tasks.remove(at: i - 1)
        print("Removed: \(removedTask)")
      } else {
        print("Invalid task number.")
      }

    case "3":
      if tasks.isEmpty {
        print("No tasks available.")
      } else {
        print("Current Tasks:")
        for (i, task) in tasks.enumerated() {
          print("\(i + 1). \(task)")
        }
      }

    case "4":
      if tasks.isEmpty {
        print("No tasks to reverse.")
      } else {
        tasks.reverse()
        print("Tasks reversed.")
      }

    case "5":
      return

    default:
      print("Invalid option.")
    }
  }
}

// MARK: - 3. Dictionaries Demo
var movieRatings: [String: Int] = [:]

@MainActor
func runDictDemo() {
  while true {
  print("""

  -- Movie Ratings --
  1. Add/Update Rating
  2. Remove Movie
  3. View All Ratings
  4. Back to Menu
  """)

  switch readLine() {
    case "1":
      print("Enter movie name:")
      let movie = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

      if movie.isEmpty {
        print("Movie name cannot be empty.")
        continue
      }

      print("Enter rating (1-5):")
      if let ratingStr = readLine(), let rating = Int(ratingStr), (1...5).contains(rating) {
        movieRatings[movie] = rating
        print("Rating saved.")
      } else {
        print("Invalid rating. Please enter a number from 1 to 5.")
      }

    case "2":
      print("Enter movie to remove:")
      let movie = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

      if movieRatings[movie] != nil {
        movieRatings[movie] = nil
        print("Movie removed.")
      } else {
        print("Movie not found.")
      }

    case "3":
      if movieRatings.isEmpty {
        print("No movie ratings available.")
      } else {
        print("Movie Ratings:")
        for (movie, rating) in movieRatings {
          print("\(movie): \(rating)")
        }
      }

    case "4":
      return

    default:
      print("Invalid option.")
    }
  }
}

// MARK: - 4. Sets Demo
@MainActor
func runSetDemo() {
  print("Enter first grocery list (comma-separated):")
  let listA = readLine()?
  .split(separator: ",")
  .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
  .filter { !$0.isEmpty } ?? []

  print("Enter second grocery list (comma-separated):")
  let listB = readLine()?
  .split(separator: ",")
  .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
  .filter { !$0.isEmpty } ?? []

  let setA = Set(listA)
  let setB = Set(listB)

  print("Union: \(Array(setA.union(setB)).sorted())")
  print("Intersection: \(Array(setA.intersection(setB)).sorted())")
  print("Are disjoint? \(setA.isDisjoint(with: setB))")
}

// MARK: - 5. Loops Demo: FizzBuzz
@MainActor
func runFizzBuzz() {
  for i in 1...100 {
    switch (i % 3 == 0, i % 5 == 0) {
    case (true, true):
      print("FizzBuzz", terminator: " ")
    case (true, false):
      print("Fizz", terminator: " ")
    case (false, true):
      print("Buzz", terminator: " ")
    default:
      print(i, terminator: " ")
    }
  }
  print()
}

// MARK: - 6. Strings Demo
@MainActor
func runStringDemo() {
  print("Enter a string:")
  if let input = readLine(), input.count >= 5 {
    let slice = input.prefix(5)
    print("First 5 chars: \(slice)")
    print("Unicode scalars:")
    for scalar in slice.unicodeScalars {
      print("\(scalar) - U+\(String(format: "%04X", scalar.value))")
    }
  } else {
    print("Input too short.")
  }
}

// MARK: - 7. Functions Demo: Bean Sifter
func siftBeans(fromGroceryList list: [String]) -> (beans: [String], other: [String]) {
  let beans = list.filter { $0.lowercased().contains("bean") }
  let other = list.filter { !$0.lowercased().contains("bean") }
  return (beans, other)
}

@MainActor
func runFuncDemo() {
  print("Enter grocery items (comma-separated):")
  let input = readLine() ?? ""
  let items = input
  .split(separator: ",")
  .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
  .filter { !$0.isEmpty }

  let result = siftBeans(fromGroceryList: items)
  print("Beans: \(result.beans)")
  print("Other: \(result.other)")
}

// MARK: - Entry Point
@MainActor
func startApp() {
  while true {
    showMenu()

    switch readLine() {
    case "1":
      runOptionalsDemo()
    case "2":
      runArrayDemo()
    case "3":
      runDictDemo()
    case "4":
      runSetDemo()
    case "5":
      runFizzBuzz()
    case "6":
      runStringDemo()
    case "7":
      runFuncDemo()
    case "8":
      print("Goodbye!")
      exit(0)
    default:
      print("Invalid option.")
    }
  }
}

startApp()
