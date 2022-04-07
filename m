From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] powerline-go: enable tests
Date: Thu, 07 Apr 2022 10:16:00 +0000
Message-ID: <167675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167675
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

powerline-go: enable tests

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   Test_detectShell
=== RUN   Test_detectShell/#00
=== RUN   Test_detectShell//bin/sh
=== RUN   Test_detectShell//bin/bash
=== RUN   Test_detectShell//usr/local/bin/bash5
=== RUN   Test_detectShell//usr/bin/zsh
--- PASS: Test_detectShell (0.00s)
    --- PASS: Test_detectShell/#00 (0.00s)
    --- PASS: Test_detectShell//bin/sh (0.00s)
    --- PASS: Test_detectShell//bin/bash (0.00s)
    --- PASS: Test_detectShell//usr/local/bin/bash5 (0.00s)
    --- PASS: Test_detectShell//usr/bin/zsh (0.00s)
PASS
ok  	github.com/justjanne/powerline-go	0.002s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167675
base-commit: 8ce60904baea197eb3488a3c35d597c077884bb1
