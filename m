From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [22.11] python3Packages.tensorflow: add patches for many CVEs
Date: Thu, 06 Apr 2023 12:03:59 +0000
Message-ID: <224988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224988
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://nvd.nist.gov/vuln/detail/CVE-2023-27579
https://nvd.nist.gov/vuln/detail/CVE-2023-25801
https://nvd.nist.gov/vuln/detail/CVE-2023-25676
https://nvd.nist.gov/vuln/detail/CVE-2023-25675
https://nvd.nist.gov/vuln/detail/CVE-2023-25674
https://nvd.nist.gov/vuln/detail/CVE-2023-25673
https://nvd.nist.gov/vuln/detail/CVE-2023-25671
https://nvd.nist.gov/vuln/detail/CVE-2023-25670
https://nvd.nist.gov/vuln/detail/CVE-2023-25669
_Not_ https://nvd.nist.gov/vuln/detail/CVE-2023-25668 (see https://github.com/tensorflow/tensorflow/commit/1c2e7f425529ce166f597b512e3bf524f34cda1a)
https://nvd.nist.gov/vuln/detail/CVE-2023-25667
https://nvd.nist.gov/vuln/detail/CVE-2023-25665
https://nvd.nist.gov/vuln/detail/CVE-2023-25666
https://nvd.nist.gov/vuln/detail/CVE-2023-25664
https://nvd.nist.gov/vuln/detail/CVE-2023-25663
https://nvd.nist.gov/vuln/detail/CVE-2023-25662
https://nvd.nist.gov/vuln/detail/CVE-2023-25660
https://nvd.nist.gov/vuln/detail/CVE-2023-25659
https://nvd.nist.gov/vuln/detail/CVE-2023-25658

Still have to mark the `-bin` variant insecure as we can't patch that.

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224988
base-commit: 9ede5d5b569bb9c5c0e7ed4d89cbc926f9f905d4
