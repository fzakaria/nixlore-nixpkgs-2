From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ctop: enable tests
Date: Wed, 06 Apr 2022 14:15:15 +0000
Message-ID: <167539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167539
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ctop: enable tests

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestSplitEmptyLine
--- PASS: TestSplitEmptyLine (0.00s)
=== RUN   TestSplitLineShorterThanLimit
--- PASS: TestSplitLineShorterThanLimit (0.00s)
=== RUN   TestSplitLineLongerThanLimit
--- PASS: TestSplitLineLongerThanLimit (0.00s)
=== RUN   TestSplitLineSameAsLimit
--- PASS: TestSplitLineSameAsLimit (0.00s)
PASS
ok  	github.com/bcicen/ctop/widgets	0.001s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167539
base-commit: 6c79fb0c39a7f9c829e2c697ad03a9d5da4d4f59
