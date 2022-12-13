From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xrdp: add many `knownVulnerabilities`
Date: Tue, 13 Dec 2022 00:23:12 +0000
Message-ID: <205860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205860
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://nvd.nist.gov/vuln/detail/CVE-2020-4044
https://nvd.nist.gov/vuln/detail/CVE-2022-23468
https://nvd.nist.gov/vuln/detail/CVE-2022-23477
https://nvd.nist.gov/vuln/detail/CVE-2022-23478
https://nvd.nist.gov/vuln/detail/CVE-2022-23479
https://nvd.nist.gov/vuln/detail/CVE-2022-23480
https://nvd.nist.gov/vuln/detail/CVE-2022-23481
https://nvd.nist.gov/vuln/detail/CVE-2022-23482
https://nvd.nist.gov/vuln/detail/CVE-2022-23483
https://nvd.nist.gov/vuln/detail/CVE-2022-23484
https://nvd.nist.gov/vuln/detail/CVE-2022-23493
https://nvd.nist.gov/vuln/detail/CVE-2022-23613

`xrdp` has no maintainer, the last attempt to bump & refactor it stalled: #83922

I think the only sensible action is to start the process for removal.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205860
base-commit: 55241c4bd5f75175759b58607f5215562fc20cc8
