From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/terminfo: Add missing terminfo outputs
Date: Mon, 04 Sep 2023 23:10:34 +0000
Message-ID: <253334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253334
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- In NixOS' `terminfo` module, added missing pkgs (`rio` and `tmux`) which already had a `terminfo` output.
  According to `git log`, that list wasn't updated since it was added in 2021.
- Improved the nixlang snippet used to generate the list.
- Added missing `terminfo` outputs to `contour`, `st`, and `yaft`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)
    - [x] `allTerminfo`
    - [x] `terminal-emulators.st`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all new `terminfo` outputs.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253334
base-commit: 4c160598a8af79291085a6172a6d349c4cd46460
