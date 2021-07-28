From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vlc: add srt support
Date: Wed, 28 Jul 2021 19:39:04 +0000
Message-ID: <131866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131866
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This enables the protocol `srt://` for vlc and downstream packages.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
4 packages marked as broken and skipped:
libsForQt512.elisa libsForQt512.phonon-backend-vlc libsForQt514.elisa tribler

1 package failed to build:
obs-studio-plugins.obs-ndi # Depends on non-distributable file and need manual `nix-prefetch-url`.

26 packages built:
arcan.arcan arcan.arcan-wrapped arcan.durden-wrapped arcan.everyone-wrapped arcan.pipeworld-wrapped arcan.prio-wrapped arcan.xarcan elisa libsForQt5.phonon-backend-vlc libsForQt514.phonon-backend-vlc libvlc megaglest minitube obs-studio obs-studio-plugins.looking-glass-obs obs-studio-plugins.obs-gstreamer obs-studio-plugins.obs-move-transition obs-studio-plugins.obs-multi-rtmp obs-studio-plugins.wlrobs openlpFull pympress python38Packages.python-vlc python39Packages.python-vlc reaper strawberry vlc
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/131866
base-commit: 8dcfe523f716282c48311989fe028a4baa9ce7e2
