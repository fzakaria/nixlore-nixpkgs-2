From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nebula: enable tests
Date: Thu, 07 Apr 2022 19:35:43 +0000
Message-ID: <167764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167764
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nebula: enable tests

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
?   	github.com/slackhq/nebula/cmd/nebula	[no test files]
=== RUN   Test_caSummary
--- PASS: Test_caSummary (0.00s)
=== RUN   Test_caHelp
--- PASS: Test_caHelp (0.00s)
=== RUN   Test_ca
--- PASS: Test_ca (0.00s)
=== RUN   Test_keygenSummary
--- PASS: Test_keygenSummary (0.00s)
=== RUN   Test_keygenHelp
--- PASS: Test_keygenHelp (0.00s)
=== RUN   Test_keygen
--- PASS: Test_keygen (0.00s)
=== RUN   Test_help
--- PASS: Test_help (0.00s)
=== RUN   Test_handleError
--- PASS: Test_handleError (0.00s)
=== RUN   Test_printSummary
--- PASS: Test_printSummary (0.00s)
=== RUN   Test_printHelp
--- PASS: Test_printHelp (0.00s)
=== RUN   Test_printCert
--- PASS: Test_printCert (0.00s)
=== RUN   Test_signSummary
--- PASS: Test_signSummary (0.00s)
=== RUN   Test_signHelp
--- PASS: Test_signHelp (0.00s)
=== RUN   Test_signCert
--- PASS: Test_signCert (0.00s)
=== RUN   Test_verifySummary
--- PASS: Test_verifySummary (0.00s)
=== RUN   Test_verifyHelp
--- PASS: Test_verifyHelp (0.00s)
=== RUN   Test_verify
--- PASS: Test_verify (0.00s)
PASS
ok  	github.com/slackhq/nebula/cmd/nebula-cert	0.007s
```

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167764
base-commit: 216c78db4d10e85b324acca9ac0d1af7f2df2031
