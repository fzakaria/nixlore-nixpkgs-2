From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [23.05] argocd: 2.7.2 -> 2.7.14
Date: Sat, 09 Sep 2023 10:05:29 +0000
Message-ID: <254216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254216
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes CVE-2023-40025, CVE-2023-40029 and CVE-2023-40584.

https://github.com/argoproj/argo-cd/releases/tag/v2.7.14
https://github.com/argoproj/argo-cd/releases/tag/v2.7.13
https://github.com/argoproj/argo-cd/releases/tag/v2.7.12
https://github.com/argoproj/argo-cd/releases/tag/v2.7.11
https://github.com/argoproj/argo-cd/releases/tag/v2.7.10
https://github.com/argoproj/argo-cd/releases/tag/v2.7.9
https://github.com/argoproj/argo-cd/releases/tag/v2.7.8
https://github.com/argoproj/argo-cd/releases/tag/v2.7.7
https://github.com/argoproj/argo-cd/releases/tag/v2.7.6
https://github.com/argoproj/argo-cd/releases/tag/v2.7.5
https://github.com/argoproj/argo-cd/releases/tag/v2.7.4
https://github.com/argoproj/argo-cd/releases/tag/v2.7.3

## Things done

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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 254216` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- argocd

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254216
base-commit: e2ddb1fd1cf35e5fc7a75356171c67bd0e29f147
