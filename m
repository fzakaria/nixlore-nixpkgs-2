From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kde: add font configuration
Date: Sat, 29 Jan 2022 21:29:23 +0000
Message-ID: <157315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157315
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
KDE currently uses fonts that are non-configurable. It doesn't follow the `fontconfig` entries. To change the fonts, one has to manually do so inside the configuration UI panel. 
On my system, it defaults to `Noto` and `Hack`. I changed it to `Inter` and `FiraCode`.

An option that one can use to change the fonts is desirable.

## Context

![image](https://user-images.githubusercontent.com/5113257/151678083-72e63a6f-e365-45c0-873d-63673bd398b3.png)

The config resides in `~/.config/kdeglobals`.


Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220124_0a70b37`
 - channels(me): `"nixos-21.05.4470.3b422991781, nixos-unstable-21.11pre323695.9aeeb7574fb"`
 - channels(root): `"nixos-21.11.334587.e6377ff3554, nixos-unstable-22.05pre338911.03ec468b140"`
 - nixpkgs: `/nix/store/q8fqyyh6l0apzm29x7syl04pdp886b2f-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157315
