From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pytest-randomly: 3.6.0 -> 3.10.1
Date: Wed, 25 Aug 2021 11:46:49 +0000
Message-ID: <135660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135660
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest upstream release 3.10.1

Change log:
- https://github.com/pytest-dev/pytest-randomly/blob/main/HISTORY.rst#3101-2021-08-13
- https://github.com/pytest-dev/pytest-randomly/blob/main/HISTORY.rst#3100-2021-08-13
- https://github.com/pytest-dev/pytest-randomly/blob/main/HISTORY.rst#390-2021-08-12
- https://github.com/pytest-dev/pytest-randomly/blob/main/HISTORY.rst#380-2021-05-10
- https://github.com/pytest-dev/pytest-randomly/blob/main/HISTORY.rst#370-2021-04-11

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135660
base-commit: 6c3207cd62dd776df4cda882aa53b217d2263864
