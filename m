From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Pantheon updates 2021-10-27
Date: Thu, 28 Oct 2021 07:04:43 +0000
Message-ID: <143314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143314
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Part of Pantheon 6.0.3 updates (previous one at #142810).

---

### mail

https://github.com/elementary/mail/releases/tag/6.3.0
https://github.com/elementary/mail/compare/6.2.0...6.3.0

> New features:
>
> - Secondary-click menu on the conversations list
>
> Fixes:
>
> - Ensure conversations are re-sorted by date when new messages appear
> - Fixed sender combobox after opening a mailto link
> - Mark sent messages as read
> - Fix a hang when deleting the last message in a mailbox
> - Fix an issue where some mail fails to be deleted
>
> Improvements:
>
> - Use accent color for unread message titles
> - Autoselect the next message after archiving
> - Use local time in message headers
> - Updated translations

### screenshot

https://github.com/elementary/screenshot/releases/tag/6.0.1
https://github.com/elementary/screenshot/compare/6.0.0...6.0.1

> - Add aarch64 architecture support to flatpak builds

### switchboard-plug-display

https://github.com/elementary/switchboard-plug-display/releases/tag/2.3.2
https://github.com/elementary/switchboard-plug-display/compare/2.3.1...2.3.2

> Improvements:
>
> - Move resolutions with a different aspect ratio to a submenu
> - Improve brightness in the dark style
>
> Fixes:
>
> - Show display name on all workspaces
>
> Minor updates:
>
> - Updated translations

### gala

No new release in 6.0.3 cycle.

- https://github.com/elementary/gala/pull/1266

"This will avoid breaking the multitasking view scroll once xf86-input-libinput 1.2.0 lands"

### default-settings

- https://github.com/elementary/default-settings/pull/252

---

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143314
base-commit: b25f4f082dfecfd79cefbec489c7fe585d136f78
