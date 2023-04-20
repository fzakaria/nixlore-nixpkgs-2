From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresqlPackages.timescaledb: 2.10.1 -> 2.10.2
Date: Thu, 20 Apr 2023 22:24:11 +0000
Message-ID: <227352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227352
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/timescale/timescaledb/releases/tag/2.10.2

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
```
4 packages failed to build:
postgresql11JitPackages.timescaledb postgresql11JitPackages.timescaledb-apache postgresql11Packages.timescaledb postgresql11Packages.timescaledb-apache

16 packages built:
postgresql12JitPackages.timescaledb postgresql12JitPackages.timescaledb-apache postgresql12Packages.timescaledb postgresql12Packages.timescaledb-apache postgresql13JitPackages.timescaledb postgresql13JitPackages.timescaledb-apache postgresql13Packages.timescaledb postgresql13Packages.timescaledb-apache postgresqlJitPackages.timescaledb postgresqlJitPackages.timescaledb-apache postgresql14Packages.timescaledb postgresql14Packages.timescaledb-apache postgresql15JitPackages.timescaledb postgresql15JitPackages.timescaledb-apache postgresql15Packages.timescaledb postgresql15Packages.timescaledb-apache
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227352
base-commit: 40887bb328619f925920cf244581a93c2351c0cd
