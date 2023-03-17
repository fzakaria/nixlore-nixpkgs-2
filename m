From: "equirosa" <equirosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_signal-desktop:_6.9.0_->_6.10.1,_signal-desktop-bet?= =?utf-8?q?a:_6.10.0-beta.1_-=E2=80=A6?=
Date: Fri, 17 Mar 2023 01:09:22 +0000
Message-ID: <221579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221579
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…> 6.11.0-beta.2

###### Description of changes

- Signal Desktop:
    - https://github.com/signalapp/Signal-Desktop/releases/tag/v6.10.0?notification_referrer_id=NT_kwDOAlSR6rM1ODc0MjM2NTU2OjM5MDk2ODEw
    - https://github.com/signalapp/Signal-Desktop/releases/tag/v6.10.1?notification_referrer_id=NT_kwDOAlSR6rM1ODg1MzYwMDc5OjM5MDk2ODEw
- Beta:
  - https://github.com/signalapp/Signal-Desktop/releases/tag/v6.11.0-beta.1?notification_referrer_id=NT_kwDOAlSR6rM1ODc0NDM4NTI2OjM5MDk2ODEw
  - https://github.com/signalapp/Signal-Desktop/releases/tag/v6.11.0-beta.2?notification_referrer_id=NT_kwDOAlSR6rM1ODg1MzU2MDkwOjM5MDk2ODEw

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221579
base-commit: 2438597ffa220202c8477f2ed4716d1768ffbb2f
