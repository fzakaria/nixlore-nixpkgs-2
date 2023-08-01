From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab: 16.1.2 -> 16.1.3
Date: Tue, 01 Aug 2023 19:16:47 +0000
Message-ID: <246628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246628
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
https://gitlab.com/gitlab-org/gitlab/-/blob/v16.1.3-ee/CHANGELOG.md

Fixes [CVE-2023-0632](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-0632)
Fixes [CVE-2023-1210](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-1210)
Fixes [CVE-2023-2022](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2022)
Fixes [CVE-2023-2164](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2164)
Fixes [CVE-2023-3364](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3364)
Fixes [CVE-2023-3385](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3385)
Fixes [CVE-2023-3401](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3401)
Fixes [CVE-2023-3500](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3500)
Fixes [CVE-2023-3900](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3900)
Fixes [CVE-2023-3993](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3993)
Fixes [CVE-2023-3994](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3994)
Fixes [CVE-2023-4002](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-4002)
Fixes [CVE-2023-4008](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-4008)
Fixes [CVE-2023-4011](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-4011)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/246628
base-commit: 9bb2b212c88ffa84b75977256b4ecdc3685c8724
