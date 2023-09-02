From: "pio2398" <pio2398@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Different permissions for Hack-Bold.ttf in powerline-fonts and hack-font
Date: Sat, 02 Sep 2023 09:00:05 +0000
Message-ID: <252904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252904
X-GitHub-Login: pio2398
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
[ERROR]   stderr) warning: different permissions in `/nix/store/b3maavkjg6bafcypj7if0n4vinm6n5gn-powerline-fonts-unstable-2018-11-11/share/fonts/truetype/Hack-Bold.ttf' and `/nix/store/27bg3ixyvx1ggzpman0jmn47rhy4xvad-hack-font-3.003/share/fonts/truetype/Hack-Bold.ttf': 0555 <-> 0444 at /nix/store/9k6l1j74nscpjwahlqbdrv3l8gx42qq6-builder.pl line 103.
[ERROR]   stderr) error: collision between `/nix/store/27bg3ixyvx1ggzpman0jmn47rhy4xvad-hack-font-3.003/share/fonts/truetype/Hack-Bold.ttf' and `/nix/store/b3maavkjg6bafcypj7if0n4vinm6n5gn-powerline-fonts-unstable-2018-11-11/share/fonts/truetype/Hack-Bold.ttf'
...
[ERROR]   stderr) error: builder for '/nix/store/d984sc7i3vqvhd5bn21y3c90s8ay8mm2-system-fonts.drv' failed with exit code 2;
```
From my understanding one have 444 and other 644. I am not sure which one is more valid.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Probably just try install dejavu_fonts and hack-font.

### Notify maintainers
@dywedir  (probably this PR: https://github.com/NixOS/nixpkgs/pull/251540)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 piotrek@Pc1Nix  ~/Projects/nixos-configuration   master ±  nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `""`
 - channels(piotrek): `""`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252904
