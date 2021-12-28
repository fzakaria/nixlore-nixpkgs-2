From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wireshark: 3.4.10 -> 3.6.1
Date: Tue, 28 Dec 2021 22:57:39 +0000
Message-ID: <152520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152520
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
failing with
```
-- Installing: /nix/store/lni3w6zx01zp9qbfh1xyhcc2gjbz0k7j-wireshark-qt-3.6.0/lib/wireshark/plugins/3.6/codecs/l16mono.so
mkdir: created directory '/nix/store/xmmf68wmzy3mmhf967mbwavlnw5bb1gs-wireshark-qt-3.6.0-dev/include/epan'
mkdir: created directory '/nix/store/xmmf68wmzy3mmhf967mbwavlnw5bb1gs-wireshark-qt-3.6.0-dev/include/epan/wmem'
mkdir: created directory '/nix/store/xmmf68wmzy3mmhf967mbwavlnw5bb1gs-wireshark-qt-3.6.0-dev/include/epan/ftypes'
mkdir: created directory '/nix/store/xmmf68wmzy3mmhf967mbwavlnw5bb1gs-wireshark-qt-3.6.0-dev/include/epan/dfilter'
mkdir: created directory '/nix/store/xmmf68wmzy3mmhf967mbwavlnw5bb1gs-wireshark-qt-3.6.0-dev/include/wsutil'
mkdir: created directory '/nix/store/xmmf68wmzy3mmhf967mbwavlnw5bb1gs-wireshark-qt-3.6.0-dev/include/wiretap'
cp: missing destination file operand after '/nix/store/xmmf68wmzy3mmhf967mbwavlnw5bb1gs-wireshark-qt-3.6.0-dev/include/epan/wmem/'
```
###### Things done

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152520
base-commit: c1792db42df222b0ec570bd774488f48aa0c91b1
