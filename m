From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calibre: Segmentation fault when dragging books
Date: Tue, 15 Aug 2023 23:28:21 +0000
Message-ID: <249417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249417
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Calibre Segmentation fault after attempting to combine two books by dragging one onto the other

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Calibre
2. Drag one book onto another (may have to create entries)
3. Calibre should crash

### Expected behavior
A popup confirming the merging of books

### Additional context
Originally was on hyprland (which I'm in the middle of setting up) and tried to combine books, but it wasn't letting me drag them at all, so i switched back to sway and could drag them, but instantly crashed as soon as i let go. 

Core dump [attached.](https://github.com/NixOS/nixpkgs/files/12353675/coredump.txt)

### Notify maintainers

@pSub 
@AndersonTorres 

### Metadata
```console
shaun@natrix ~> nix-shell -p nix-info --run "nix-info -m"                                     
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.10, NixOS, 23.11 (Tapir), 23.11.20230814.6e28791`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05"`
 - channels(shaun): `""`
 - nixpkgs: `/nix/store/fdy2b9n83ksarxhddniyb6wxzh9628g6-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249417
