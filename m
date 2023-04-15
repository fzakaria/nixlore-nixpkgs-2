From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] electron_24-bin: init, electron_23-bin: 23.1.1 -> 23.2.4, electron_22-bin: 22.1.0 -> 22.3.6
Date: Sat, 15 Apr 2023 11:54:08 +0000
Message-ID: <226271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226271
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
-  `electron-bin`: fix generated name in print-hashes script
- `electron_21`: mark EOL, Its support ended on April 4, 2023.
- `electron_22-bin`:
    https://github.com/electron/electron/releases/tag/v22.2.0
    https://github.com/electron/electron/releases/tag/v22.2.1
    https://github.com/electron/electron/releases/tag/v22.3.0
    https://github.com/electron/electron/releases/tag/v22.3.1
    https://github.com/electron/electron/releases/tag/v22.3.2
    https://github.com/electron/electron/releases/tag/v22.3.3
    https://github.com/electron/electron/releases/tag/v22.3.4
    https://github.com/electron/electron/releases/tag/v22.3.5
    https://github.com/electron/electron/releases/tag/v22.3.6
- `electron_23-bin`:
    https://github.com/electron/electron/releases/tag/v23.1.2
    https://github.com/electron/electron/releases/tag/v23.1.3
    https://github.com/electron/electron/releases/tag/v23.1.4
    https://github.com/electron/electron/releases/tag/v23.2.0
    https://github.com/electron/electron/releases/tag/v23.2.1
    https://github.com/electron/electron/releases/tag/v23.2.2
    https://github.com/electron/electron/releases/tag/v23.2.3
    https://github.com/electron/electron/releases/tag/v23.2.4
- `electron_24-bin`:
    https://github.com/electron/electron/releases/tag/v24.0.0
    https://github.com/electron/electron/releases/tag/v24.1.0
    https://github.com/electron/electron/releases/tag/v24.1.1
    https://github.com/electron/electron/releases/tag/v24.1.2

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226271
base-commit: 29176972b4be60f7d3eb3101f696c99f2e6ada57
