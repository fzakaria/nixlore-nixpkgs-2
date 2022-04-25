From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gortr: enable tests
Date: Mon, 25 Apr 2022 22:39:39 +0000
Message-ID: <170343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170343
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gortr: Enable tests
```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestComputeDiff
--- PASS: TestComputeDiff (0.00s)
=== RUN   TestApplyDiff
--- PASS: TestApplyDiff (0.00s)
PASS
ok  	github.com/cloudflare/gortr/lib	0.002s
=== RUN   TestDecodeJSON
--- PASS: TestDecodeJSON (0.00s)
=== RUN   TestFilterOnROAs
--- PASS: TestFilterOnROAs (0.00s)
=== RUN   TestAssertROAs
--- PASS: TestAssertROAs (0.00s)
PASS
ok  	github.com/cloudflare/gortr/prefixfile	0.002s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170343
base-commit: 031bd93ee6d10859d6d27bc1bc78a3f39269d13d
