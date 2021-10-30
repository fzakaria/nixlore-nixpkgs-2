From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Pantheon updates 2021-10-29
Date: Sat, 30 Oct 2021 02:40:31 +0000
Message-ID: <143790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143790
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Part of Pantheon 6.0.3 updates (previous one at #143513).

### capnet-assist

https://github.com/elementary/capnet-assist/releases/tag/2.4.0
https://github.com/elementary/capnet-assist/compare/2.3.0...2.4.0

> - New icon
> - Updated translations

- https://github.com/elementary/capnet-assist/pull/66

Already in `environment.systemPackages`

https://github.com/elementary/wingpanel-indicator-network/blob/3a0002087fe231971d80575acb64a7f9c80cba32/src/Indicator.vala#L73

### files

https://github.com/elementary/files/releases/tag/6.0.4
https://github.com/elementary/files/compare/6.0.3...6.0.4

> Fixes:
>
> - Show translated bookmark names when changing languages
> - Stop some audio file icons disappearing when scrolling or changing view
> - Stop brief appearance of status overlay when changing root folder in Column View
>
> Other updates:
>
> - Remove message about reporting issues when running from Terminal
> - Updated translations

### wingpanel-indicator-datetime

I am putting this to tomorrow's update, if someone wants to test this, please build NixOS on https://github.com/bobby285271/nixpkgs/commit/803f12b495b468f4adffe3ed948c9424b255406a.

### shortcut-overlay

https://github.com/elementary/shortcut-overlay/releases/tag/1.2.1
https://github.com/elementary/shortcut-overlay/compare/1.2.0...1.2.1

> - Fix the app not launching if a shortcut key is set to blank
> - Updated translations

### appcenter

https://github.com/elementary/appcenter/compare/3.8.1...3.8.2

*No dependency change.*

(I am trying to re-patch this).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/143790
base-commit: 1b0bb54223c8070d3898908a0568ff26e56d7590
