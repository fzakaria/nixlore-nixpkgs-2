From: "qjoly" <qjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] helm-dashboard: 1.3.1 -> 1.3.2
Date: Sun, 11 Jun 2023 08:26:23 +0000
Message-ID: <237160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237160
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Main change: Build and release ARM docker images
Fix yaml parsing when duplicate keys are produced by the chart
bug: fix sorting of release versions
docs: fixed typos
Doc Features: Application shutdown
Bump github.com/gin-gonic/gin from 1.8.1 to 1.9.0
Doc features: Multicluster
Bump github.com/docker/distribution from 2.8.1+incompatible to 2.8.2+incompatible
Doc Features: Repository
Doc Feature: Installed Releases List
Update build.yml
Bump github.com/gin-gonic/gin from 1.9.0 to 1.9.1 i
Bump github.com/docker/distribution from 2.8.1+incompatible to 2.8.2+incompatible
Doc feature: Release Detail
Bump github.com/docker/distribution from 2.8.1+incompatible to 2.8.2+incompatible

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237160
base-commit: e072e61f7ade884df2f448e112a62982c958788e
