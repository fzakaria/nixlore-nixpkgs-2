From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: testVersion: no one follows the manual :(
Date: Fri, 09 Sep 2022 16:37:22 +0000
Message-ID: <190524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190524
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The example from the manual:

```
passthru.tests.version = testVersion {
  package = seaweedfs;
  command = "weed version";
};
```

https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion

Literally all instances in nixpkgs use `testers.testVersion`:

https://github.com/NixOS/nixpkgs/blob/18105ef3b7c56f55d1c36ad8a023d1a79eeab0f3/pkgs/applications/networking/seaweedfs/default.nix#L23-L24

The manual and nixpkgs should be consistent. As a contributor, i should be able to use examples from the manual (it does not even work).

`error: undefined variable 'testVersion'`

### Steps to reproduce

https://github.com/NixOS/nixpkgs/search?p=1&q=testVersion

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190524
