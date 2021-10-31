From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Pantheon updates 2021-10-30
Date: Sun, 31 Oct 2021 01:18:29 +0000
Message-ID: <143922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143922
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Part of Pantheon 6.0.3 updates (previous one at #143790).

### wingpanel-indicator-datetime

https://github.com/elementary/wingpanel-indicator-datetime/releases/tag/2.3.1
https://github.com/elementary/wingpanel-indicator-datetime/compare/2.3.0...2.3.1

> Fixes:
>
> - Update current day when opening
> - Fix disappearing dates when changing between dark and light styles
> - Fix potential memory leak
>
> Improvements:
>
> - Updated translations

I decided I will still bring necessary patches to make things work.

### elementary-default-settings

No change for us, we fetchpatch https://github.com/elementary/default-settings/pull/252 in advance and for https://github.com/elementary/default-settings/pull/253 we handle dockitem ourselves.

### elementary-videos

https://github.com/elementary/videos/releases/tag/2.8.0
https://github.com/elementary/videos/compare/2.7.3...2.8.0

> New features:
>
> - Two-finger swipe to go back
>
> Other updates:
>
> - Translation updates

Seems that changes are far more than what is written on change log.

---

Overall changes: https://blog.elementary.io/elementary-os-6-odin-updates-october-2021/

Starting from 6.0.4 we will target NixOS 22.05 first and backport 21.11 when ready.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143922
base-commit: c713c5d261be7849dab40f4c635abde82eab2ffd
