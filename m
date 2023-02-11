From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: The Elder Scrolls IV: Oblivion crashes on startup
Date: Sat, 11 Feb 2023 13:51:17 +0000
Message-ID: <215831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215831
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When launching, using Wine, The Elder Scrolls IV: Oblivion (in my case, the Game of the Year Deluxe Edition from GOG, launched DRM free), the game freezes when it's supposed to load the main menu (that is, after the splash screens).

Wine version doesn't matter, like 32-bit only or WOW, I also tried Wine-GE from [nix-gaming](https://github.com/fufexan/nix-gaming), and tried with and without DXVK.

~Interestingly, if Wine is used from a FHS environment (like Bottles' or Heroic's), the game progresses a little further: it crashes only when it should show its main menu, and Wine doesn't log anything particular (nor show the window that says the program has crashed).~
Make sure to set PWD to the game's location.

I didn't test other similar games (like Fallout 3).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Wine.
2. Launch `Oblivion.exe`
3. Freeze when it's supposed to load the main menu.

### Expected behavior
Game doesn't freeze.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10-zen1, NixOS, 23.05 (Stoat), 23.05.20230209.6ccc4a5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215831
