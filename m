From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] squashfsTools: unconditionally build with lz4Support
Date: Sun, 10 Jan 2021 11:18:48 +0000
Message-ID: <108936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108936
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't think of a reason to not enable that.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  51 packages built:

- Sylk
- _1password-gui
- appimage-run
- appimagekit
- chrysalis
- deltachat-electron
- devdocs-desktop
- diffoscope
- distrobuilder
- electronplayer
- irccloud
- jitsi-meet-electron
- joplin-desktop
- keeweb
- ledger-live-desktop
- lens
- lunar-client
- lxd
- marktext
- minetime
- molotov
- mycrypto
- notable
- nuclear
- p3x-onenote
- pcloud
- plexamp
- python37Packages.binwalk
- python37Packages.binwalk-full
- python38Packages.binwalk
- python38Packages.binwalk-full
- python39Packages.binwalk
- python39Packages.binwalk-full
- radicle-upstream
- ripcord
- runwayml
- singularity
- soulseekqt
- spotify
- spotify-unwrapped
- spotifywm
- squashfsTools
- ssb-patchwork
- standardnotes
- station
- timeular
- tusk
- unityhub
- wootility
- zettlr
- zulip

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108936
base-commit: 641cbc17b1c3379981bff06d788dba86e98a78a1
