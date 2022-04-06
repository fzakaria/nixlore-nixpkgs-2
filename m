From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] certigo: enable tests
Date: Wed, 06 Apr 2022 14:48:45 +0000
Message-ID: <167546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167546
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

certigo: enable tests

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestDump
--- PASS: TestDump (0.00s)
=== RUN   TestDumpMissingFile
--- PASS: TestDumpMissingFile (0.00s)
=== RUN   TestConnect
--- PASS: TestConnect (0.00s)
PASS
ok      github.com/square/certigo/cli   0.007s
=== RUN   TestPrivateKey
--- PASS: TestPrivateKey (0.00s)
=== RUN   TestTrustedCert
--- PASS: TestTrustedCert (0.00s)
PASS
ok      github.com/square/certigo/jceks 0.002s
=== RUN   TestExtract
--- PASS: TestExtract (0.00s)
PASS
ok      github.com/square/certigo/pkcs7 0.001s
=== RUN   TestNilPacket
--- PASS: TestNilPacket (0.00s)
=== RUN   TestConnReadErr
--- PASS: TestConnReadErr (0.01s)
PASS
ok      github.com/square/certigo/starttls/ldap 0.012s
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167546
base-commit: 8ffc4aa12ef909ce7a44ebf93ad6cc36231eabdc
