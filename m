From: "AlexGoico" <AlexGoico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Desktop Item to Google-Play-Music-Desktop-Player
Date: Thu, 17 Sep 2020 01:11:57 +0000
Message-ID: <98139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98139
X-GitHub-Login: AlexGoico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There is no desktop item after installing google play music player.

**To Reproduce**
1. Install nixos
2. Enable KDE plasma in configuration.nix
3. `nix-env -i google-play-music-desktop-player`
4. Open the KDE search menu and search for google play music -- no results appear.

**Expected behavior**
When you search for google play music after installing google-play-music-desktop-player it should appear in the search bar as an option.

**Screenshots**
N/A

**Additional context**
This is an enhancement not a bug. This can probably most easily be fixed by using `makeDekstopItem`. See jetbrains IDE as an example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jetbrains/common.nix

**Notify maintainers**
@SuprDewd 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.61, NixOS, 20.03.2964.252bfe01075 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(typedeph): `""`
 - channels(root): `"nixos-20.03.2964.252bfe01075"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98139
