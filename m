From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] saml2aws: enable tests
Date: Wed, 06 Apr 2022 08:47:16 +0000
Message-ID: <167503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167503
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

saml2aws: enable tests

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestExtractAWSAccounts
--- PASS: TestExtractAWSAccounts (0.00s)
=== RUN   TestAssignPrincipals
--- PASS: TestAssignPrincipals (0.00s)
=== RUN   TestLocateRole
--- PASS: TestLocateRole (0.00s)
=== RUN   TestParseRoles
--- PASS: TestParseRoles (0.00s)
=== RUN   TestProviderList_Keys
--- PASS: TestProviderList_Keys (0.00s)
=== RUN   TestProviderList_Mfas
--- PASS: TestProviderList_Mfas (0.00s)
=== RUN   TestExtractAwsRoles
--- PASS: TestExtractAwsRoles (0.00s)
=== RUN   TestExtractSessionDuration
--- PASS: TestExtractSessionDuration (0.00s)
=== RUN   TestExtractDestinationURL
--- PASS: TestExtractDestinationURL (0.00s)
=== RUN   TestExtractDestinationURL2
--- PASS: TestExtractDestinationURL2 (0.00s)
=== RUN   TestExtractMFATokenDuration
--- PASS: TestExtractMFATokenDuration (0.00s)
=== RUN   TestExtractMFATokenDuration2
    saml_test.go:62: parsing time "This-is-invalid-2016-09-10F32:59:39.387Z" as "2006-01-02T15:04:05Z07:00": cannot parse "This-is-invalid-2016-09-10F32:59:39.387Z" as "2006"
--- PASS: TestExtractMFATokenDuration2 (0.00s)
PASS
ok  	github.com/versent/saml2aws/v2	0.003s
?   	github.com/versent/saml2aws/v2/cmd/saml2aws	[no test files]
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167503
base-commit: 8e999fdcf054e42c507bb564b1b0b8a960d6d8fd
