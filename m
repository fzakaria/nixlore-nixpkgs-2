From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos/hidpi: Harmonise default with documented recommendations
Date: Wed, 05 Oct 2022 14:24:49 +0000
Message-ID: <194594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194594
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

In the NixOS `hidpi` module:
- Disable anti-aliasing and font hinting, as per documented recommendations for hiDPI screens;
- Don't set subpixel order (irrelevant with subpixel rendering disabled)
- Minor refactor

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - ~~x86_64-darwin~~
  - ~~aarch64-darwin~~
- ~~For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))~~
- [x] Tested, manually (no applicable NixOS tests)
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- ~~Tested basic functionality of all binary files (usually in `./result/bin/`)~~
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - ~~(Package updates) Added a release notes entry if the change is major or breaking~~
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - ~~(Module addition) Added a release notes entry if adding a new NixOS module~~
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/194594
base-commit: 5a1dc8acd977ff3dccd1328b7c4a6995429a656b
