From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Thu, 07 Sep 2023 15:36:25 +0000
Message-ID: <253876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- nixos/sudo:
  - [x] Many, many refactors
  - [x] Check `sudoers`' syntax using the configured package
  - [x] Added `defaultOptions` config option, that can override behaviour incompatible with sudo-rs
- [x] nixos/terminfo: Added option not to add extra sudo config which is incompatible with sudo-rs
- [x] Quickly looked through other NixOS modules for potential incompatibilities with sudo-rs,
      added an assertion in the only one I found (`x2goserver`)
- [x] Add NixOS test for `sudo-rs`

See tracking issue #253465

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [x] (Module updates) Added a release notes entry if the change is significant
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253876
base-commit: 08c3198f1c6fd89a09f8f0ea09b425028a34de3e
