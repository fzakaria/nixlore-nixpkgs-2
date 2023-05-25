From: "DGSZink" <DGSZink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PPSSPP-Qt missing app icon
Date: Thu, 25 May 2023 20:03:06 +0000
Message-ID: <234056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234056
X-GitHub-Login: DGSZink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Missing application icon.
I looked at the ".desktop" file and inside is written "Icon = ppsspp", but I can't find an icon with that name.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Search for "ppsspp" in KDE/Gnome or using anything that can show app icons.
2. Icon isn't shown, for example, on Gnome it just shows the default icon for binaries.

### Expected behavior
The icon appears when searching for the app.

### Notify maintainers
@AndersonTorres

### Metadata
Please run nix-shell -p nix-info --run "nix-info -m" and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.3-xanmod1, NixOS, 23.11 (Tapir), 23.11.20230524.f91ee30`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/38rzi6kzh5ilbpdgpvd8aj34vksgkcfa-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234056
