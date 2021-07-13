From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modemmanager: 1.16.6 -> 1.16.8
Date: Tue, 13 Jul 2021 18:55:07 +0000
Message-ID: <130122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130122
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump.

https://lists.freedesktop.org/archives/modemmanager-devel/2021-July/008737.html
```
ModemManager 1.16.8
-------------------------------------------

  * MBIM:
    ** Fixed wrong session id management when multiple bearers are created.

  * Modem interface:
    ** Fixed the enabling operation on multiple plugins that don't have explicit power up/down operations.

  * libmm-glib:
    ** Modem interface: added missing input argument checks.
    ** Messaging interface: fixed get_supported_storages() handling when it's called several consecutive times.
    ** 3GPP interface: fixed initial EPS bearer settings property updates.

  * plugins:
    ** cinterion: fixed double free when loading initial EPS context.

  * udev:
    ** Explicitly ignore "FIREHOSE" WWAN ports.
    ** Add support to match WWAN type via sysfs attributes.

  * Several other minor improvements and fixes.
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130122
base-commit: 5779c9a1dd9fc558263f7897b425a319fba29195
