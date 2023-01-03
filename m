From: "meierw" <meierw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulumi: 3.49.0 -> 3.50.2
Date: Tue, 03 Jan 2023 14:28:21 +0000
Message-ID: <208883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208883
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Upgraded `pulumi` from 3.49.0 to 3.50.2

A new test was introduced in `pulumi` repo, which relies on a specific directory structure and `go.mod` being in that structure.
Due to my limited knowledge of where/how nix runs the tests, as well as what exactly these new tests are testing, I added some logic to skip this new test.

The new code, which introduced this new test can be found here. https://github.com/pulumi/pulumi/commit/6642fb5f1a407673872eeced96df6fc0af417431

Not sure if this is merge worthy, or does this test logic need to be fixed.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - with the tests inherited from pulumi repo, which run during build
- [x] Tested compilation of all pulumiPackages that depend on this change
- [x] Tested basic functionality of all binary files in `./result/bin/`, by calling the built binaries
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).... I think.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208883
base-commit: 64bf8c69613eb6d83c8cbe7e83d381a72def83b2
