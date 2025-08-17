//
//  ViewController.swift
//  SetAndSort
//
//  Created by 송재훈 on 8/17/25.
//

import UIKit

class ViewController: UIViewController {
    let keywords: Set<Keyword> = [
        .init(text: "q", date: .init(timeIntervalSinceNow: 10)),
        .init(text: "w", date: .init(timeIntervalSinceNow: 11)),
        .init(text: "e", date: .init(timeIntervalSinceNow: 12)),
        .init(text: "r", date: .init(timeIntervalSinceNow: 13)),
        .init(text: "t", date: .init(timeIntervalSinceNow: 12)),
        .init(text: "r", date: .init(timeIntervalSinceNow: 11)),
        .init(text: "r", date: .init(timeIntervalSinceNow: 10)),
    ]
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("set", keywords)
        print()
        print("sorted", keywords.sorted())
    }
}

struct Keyword: Codable {
    let text: String
    let date: Date
    
    init(text: String, date: Date = Date()) {
        self.text = text
        self.date = date
    }
}

extension Keyword: Hashable {
    func hash(into hasher: inout Hasher) {
        hasher.combine(text)
    }
    
    static func ==(lhs: Keyword, rhs: Keyword) -> Bool {
        lhs.text == rhs.text
    }
}

extension Keyword: Comparable {
    static func < (lhs: Keyword, rhs: Keyword) -> Bool {
        lhs.date < rhs.date
    }
}

#Preview {
    ViewController()
}
