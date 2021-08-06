From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SuperTuxKart crashes unless launched in fullscreen
Date: Fri, 06 Aug 2021 18:13:52 +0000
Message-ID: <132921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132921
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
~Game crashes at launch unless the `-f` flag is specified.~

Game crashes at launch 9 out of 10 times.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add SuperTuxKart to `environment.systemPackages`
2. Launch SuperTuxKart without special options via Plasma or terminal

### Expected behavior
The game launches

### Additional context
Following generic error message appears before the GUI is loaded:
```console
$ supertuxkart 
[verbose  ] main: Error messages and other text output will be logged to /home/johannes/.config/supertuxkart/config-0.10/stdout.log.
[info   ] [FileManager]: Data files will be fetched from: '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/'
[info   ] [FileManager]: Data files will be fetched from: '/nix/store/awinswl7k10gv160hi3b0rmyp27pgii6-stk-assets/'
[info   ] [FileManager]: User directory is '/home/johannes/.config/supertuxkart/config-0.10/'.
[info   ] [FileManager]: Addons files will be stored in '/home/johannes/.local/share/supertuxkart/addons/'.
[info   ] [FileManager]: Screenshots will be stored in '/home/johannes/.local/share/supertuxkart/screenshots/'.
[info   ] [FileManager]: User-defined grand prix will be stored in '/home/johannes/.local/share/supertuxkart/grandprix/'.
[info   ] [FileManager]: Asset 0 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/challenges/'.
[info   ] [FileManager]: Asset 1 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/gfx/'.
[info   ] [FileManager]: Asset 2 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/grandprix/'.
[info   ] [FileManager]: Asset 3 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/gui/icons/'.
[info   ] [FileManager]: Asset 4 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/gui/screens/'.
[info   ] [FileManager]: Asset 5 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/gui/dialogs/'.
[info   ] [FileManager]: Asset 6 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/replay/'.
[info   ] [FileManager]: Asset 7 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/shaders/'.
[info   ] [FileManager]: Asset 8 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/skins/'.
[info   ] [FileManager]: Asset 9 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/ttf/'.
[info   ] [FileManager]: Asset 10 will be loaded from '/nix/store/nd4i81cxy0acm5ppgg99f37x2bhcdmzc-supertuxkart-1.2/share/supertuxkart/data/po/'.
[info   ] [FileManager]: Asset 11 will be loaded from '/nix/store/awinswl7k10gv160hi3b0rmyp27pgii6-stk-assets/library/'.
[info   ] [FileManager]: Asset 12 will be loaded from '/nix/store/awinswl7k10gv160hi3b0rmyp27pgii6-stk-assets/models/'.
[info   ] [FileManager]: Asset 13 will be loaded from '/nix/store/awinswl7k10gv160hi3b0rmyp27pgii6-stk-assets/music/'.
[info   ] [FileManager]: Asset 14 will be loaded from '/nix/store/awinswl7k10gv160hi3b0rmyp27pgii6-stk-assets/sfx/'.
[info   ] [FileManager]: Asset 15 will be loaded from '/nix/store/awinswl7k10gv160hi3b0rmyp27pgii6-stk-assets/textures/'.
[info   ] [FileManager]: Asset 16 will be loaded from '/nix/store/awinswl7k10gv160hi3b0rmyp27pgii6-stk-assets/tracks/'.
..:: Antarctica Rendering Engine 2.0 ::..
X connection to :0 broken (explicit kill or server shutdown).
```
### Notify maintainers

@pyrolagus @peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-21.11pre304061.dd14e5d78e9"`
 - channels(johannes): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: super-tux-kart
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132921
