From: "brandonweeks" <brandonweeks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xen: 4.10.4 -> 4.12.4
Date: Thu, 06 Jan 2022 03:44:47 +0000
Message-ID: <153678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153678
X-GitHub-Login: brandonweeks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Xen 4.10 has been [unsupported upstream](https://xenbits.xen.org/docs/unstable/support-matrix.html) for over 2 and a half years, in which time it has accumulated 38 unpatched Xen Security Advisories. This change removes the 4.10 version of Xen and replaces it with the oldest version of Xen still receiving security patches, 4.12.4.

Fixes:
* XSA-298
* XSA-299
* XSA-301
* XSA-302
* XSA-303
* XSA-304
* XSA-305
* XSA-306
* XSA-307
* XSA-308
* XSA-309
* XSA-310
* XSA-311
* XSA-312
* XSA-313
* XSA-314
* XSA-316
* XSA-318
* XSA-317
* XSA-319
* XSA-320
* XSA-321
* XSA-327
* XSA-328
* XSA-333
* XSA-334
* XSA-335
* XSA-336
* XSA-337
* XSA-338
* XSA-339
* XSA-340
* XSA-342
* XSA-343
* XSA-344
* XSA-345
* XSA-346
* XSA-347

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153678
base-commit: d11fa76aadc17372e91844bb59ed252377819b69
