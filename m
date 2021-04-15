From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mujs: 1.0.9 -> 1.1.1
Date: Thu, 15 Apr 2021 08:35:51 +0000
Message-ID: <119521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119521
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Version update.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

- anki
- ankisyncd
- celluloid (gnome-mpv)
- curseradio
- hydrus
- jellyfin-media-player
- jellyfin-mpv-shim
- jftui
- minitube
- mnemosyne
- mpc-qt
- mpv (mpv-with-scripts)
- mpv-unwrapped
- mpvScripts.mpris
- mujs
- plex-media-player
- plex-mpv-shim
- python38Packages.mpv
- python39Packages.mpv
- qimgv
- somafm-cli
- sublime-music
- ytfzf

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119521
base-commit: 9c8cb61854439b7ce67272d7449314c51dd71fc4
