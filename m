From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 19 Nov 2022 06:04:49 +0000
Message-ID: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Impacted packages:

| Package  | Maintainers |
|  -----   |  ---------  |
| `afl`    | @thoughtpolice @risicle |
| `cassandra{,_3_0,_3_11,_4}` | @roberth |
| `dia` | @7c6f434c |
| `dictdDBs.wiktionary` | @alyssais |
| `dictdDBs.wordnet` | N/A |
| `fcitx-engines.mozc` | @gebner @ericsagnes |
| `foundationdb{51,52,60}` | @thoughtpolice |
| `gnome2.gnome_python_desktop` | @cillianderoiste |
| `gnome2.gnome_python` | @qknight |
| `gnubg` | @ehmry |
| `hexio` | @leenaars |
| `linuxPackages.hyperv-daemons` | @peterhoeg |
| `manta` | @jbedo |
| `neard` | @jtojnar |
| `neuron-full` | @adevress |
| `palemoon` | @AndersonTorres @OPNA2608 |
| `pam_usb` | N/A |
| `platypus` | @jbedo |
| `rabbitmq-java-client` | N/A |
| `rethinkdb` | @thoughtpolice @bluescreen303 |
| `retrofe` | @hrdinka |
| `storm` | @edwtjo @vizanto |
| `strelka` | @jbedo |
| `trustedGrub` | N/A |
| `xtrlock-pam` | N/A |
| `z3_4_4_0` | @thoughtpolice @ttuegel |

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201859
base-commit: db007a3cdf2ee7ec9cb6606bbb03547a9d45b6f8
