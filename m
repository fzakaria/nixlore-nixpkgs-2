From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.11] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Mon, 09 Jan 2023 22:47:06 +0000
Message-ID: <209959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209959
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://nvd.nist.gov/vuln/detail/CVE-2022-36354
https://nvd.nist.gov/vuln/detail/CVE-2022-38143
https://nvd.nist.gov/vuln/detail/CVE-2022-41639
https://nvd.nist.gov/vuln/detail/CVE-2022-41649
https://nvd.nist.gov/vuln/detail/CVE-2022-41684
https://nvd.nist.gov/vuln/detail/CVE-2022-41794
https://nvd.nist.gov/vuln/detail/CVE-2022-41837
https://nvd.nist.gov/vuln/detail/CVE-2022-41838
https://nvd.nist.gov/vuln/detail/CVE-2022-41977
https://nvd.nist.gov/vuln/detail/CVE-2022-41981
https://nvd.nist.gov/vuln/detail/CVE-2022-41988
https://nvd.nist.gov/vuln/detail/CVE-2022-41999
https://nvd.nist.gov/vuln/detail/CVE-2022-43592
https://nvd.nist.gov/vuln/detail/CVE-2022-43593
https://nvd.nist.gov/vuln/detail/CVE-2022-43594
https://nvd.nist.gov/vuln/detail/CVE-2022-43595
https://nvd.nist.gov/vuln/detail/CVE-2022-43596
https://nvd.nist.gov/vuln/detail/CVE-2022-43597
https://nvd.nist.gov/vuln/detail/CVE-2022-43598
https://nvd.nist.gov/vuln/detail/CVE-2022-43599
https://nvd.nist.gov/vuln/detail/CVE-2022-43600
https://nvd.nist.gov/vuln/detail/CVE-2022-43601
https://nvd.nist.gov/vuln/detail/CVE-2022-43602
https://nvd.nist.gov/vuln/detail/CVE-2022-43603

Partial backport of #208013, leaving it `opencolorio_1`-based to reduce unnecessary change.

I did look at patching openimageio 2.2 but the changes were just too extensive.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209959
base-commit: b3864081f6c2941bbb11d10659fe061d6ea90b84
