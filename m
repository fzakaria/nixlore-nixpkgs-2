From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gosec: enable tests
Date: Wed, 04 May 2022 16:41:20 +0000
Message-ID: <171553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171553
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gosec: enable tests


```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestRules
Running Suite: Sort issues Suite - /build/source/cmd/gosec
==========================================================
Random Seed: 1651682220

Will run 4 of 4 specs
••••

Ran 4 of 4 Specs in 0.000 seconds
SUCCESS! -- 4 Passed | 0 Failed | 0 Pending | 0 Skipped
--- PASS: TestRules (0.00s)
PASS
ok  	github.com/securego/gosec/v2/cmd/gosec	0.040s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171553
base-commit: 9a41fab23f1cb09df7137c0ac437be1d8e71dbec
