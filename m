From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Documentation: Add UML diagrams
Date: Tue, 20 Sep 2022 10:25:50 +0000
Message-ID: <192058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192058
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Following the meeting with @fricklerhandwerk, here's a new pull request against the documentation.

This PR:

- [ ] Add a "pull request workflow" activity diagram, viewable [directly on Github](https://github.com/drupol/nixpkgs/blob/doc/add-uml-diagrams/doc/diagrams/pull-request.plantuml) or editable on [Plantuml](//www.plantuml.com/plantuml/png/ZPFFRjim3CRlVWe20ORaiALR_pHD2wzR3jqEsOfrmywAJTj2PCcJwBe5yl2Z746jsWpOmR52aTJl-qHVEnAM-bPb94aXV9CFni5RkEsL0ej_UdG4Wx7RIfaXQr2KQBE6g7FB-RoMrFIRTuLfvrpt_MwkvKEthLs6kWofiIrl_xDjjfkS79qlYgFTpTXnnu7QukDkBQGcVj3wqD18mjtAQB9oqvFXO9R-7SLa09Crbh9lxr3SM4Izl7hJgTxbSDTlMacWSO3k6SbbnZNnR03Etw1IEQo-Bk57eBLuBxckigQ5mfG8Pc0kDzQc5C2v7GeFaYm1bE2-y0KjXi165Dj1sD8VMR4TEVpgIa48x2cJJjqi7pCJF80HiJ1r8EmrlwETBfQaL146s4Y5CFtSIrM2T51xapxE_79wLHXbx79IBKxVdrpasin06tgAVpXUd1sVvO_ePbaYC40fKx2Atq8Ii20GNMVDlL3iqqkzHICeXrkfQsZZFGVu5DHtysba32YZwu3A306EASUoP602KOUwa2g7jTXYkCGyUstF_zz6ohPgXAxHGHWbB0_3lKIJ5KoVZ-2-Y1-fsIrPpe0Qr2EL8zFn0fN3CME_xoEwb1M_mvsCbg9t_zDeEXwOyHHYihWuFSVJg7QDjZvGvJVJ3-GbFJJ2ZUvrnj9-ojrp7wAM-2NwkLrP58InBZdOUnr5QnFb1XmGDQjuhOZxDoWivV2p4Nhh3uRYwPelzssYecG2U2Exvf--LNy1).
- [ ] Update `doc/contributing/contributing-to-documentation.chapter.md` and include a paragraph on how to update diagrams

TODOs:
- [ ] Split diagrams to have smaller diagrams
- [ ] Add links to other diagrams

###### Description of changes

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192058
base-commit: 64218c38f4450acdf5793ff0e90850281a1bf0f4
