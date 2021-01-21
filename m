From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scons: 4.0.1 -> 4.1.0
Date: Thu, 21 Jan 2021 12:40:31 +0000
Message-ID: <110328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110328
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
134 packages updated:
aj-snapshot alfred aspcud audiality2 bombono btanks cabal2nix calligra carla chaps conky d1x-rebirth-full d2x-rebirth-full dep2nix-unstable digikam digikam direwolf dxx-rebirth dxx-rebirth dxx-rebirth endless-sky faust2jack-unstable faust2jaqt-unstable fceux-unstable ffado ffado fluxus foxtrotgps foxtrotgps gambatte giada git git git-with-svn glob2 godot godot-headless godot-server goxel gpredict gpsd gringo gtklick hammer-e7aa734 hydra jack1 jack2 jackmix jackmix kde-gtk-config kde-gtk-config kde-gtk-config kde-gtk-config kexi klick koboredux koboredux kreport kreport kreport littlegptracker-unstable lprof lsp-plugins ltc-tools luppp lutris lutris lutris-original marble marble marble marble mariadb-galera mixxx mongodb mongodb mongodb mongodb mongodb mooSpace-unstable nix-prefetch-scripts nix-prefetch-svn nix-update-source nova-filters nsis ocaml4.10.0-dune-release opam opam ori patroni perl5.30.3-SVN-Simple perl5.32.0-SVN-Simple pulseeffects python3.7-pysvn python3.7-ydiff python3.8-pysvn python3.8-ydiff python3.9-pysvn python3.9-ydiff qlandkartegt rabbitvcs rapidsvn rhvoice-unstable rmlint scons (4.0.1 → 4.1.0) serf shotcut sonic-pi soundtracker subversion subversion subversion subversion-client svn-all-fast-export svn2git svnfs swift-im swiften Tambura tetraproc the-powder-toy toluapp tuxguitar urjtag vcstool vdrift-git vdrift-git-with-data viking webbrowser webcamoid xboxdrv xsettingsd ydiff zombietrackergps
```
nixpkgs-review results: WIP
Current status: `[1/120/164 built (5 failed)` and all 5 failures are unrelated. The rest should be fine then.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110328
base-commit: e48b0ede04e07de95a7974a7829f9ae4ffd1a334
