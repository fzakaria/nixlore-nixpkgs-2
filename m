From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curlie: enable tests
Date: Fri, 08 Apr 2022 13:08:15 +0000
Message-ID: <167870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167870
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* curlie: enable tests

Related: #167258

@terlar review and either approve or close this PR.

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestParse
--- PASS: TestParse (0.00s)
=== RUN   TestParsePost
--- PASS: TestParsePost (0.00s)
=== RUN   TestParseHead
--- PASS: TestParseHead (0.00s)
PASS
ok  	github.com/rs/curlie/args	0.001s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167870
base-commit: 24dddc18c7b6cb05aa6304ec1b7ddad679201ff4
