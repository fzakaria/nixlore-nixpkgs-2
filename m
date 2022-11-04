From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthingtray: error loading plasmoid's QML
Date: Fri, 04 Nov 2022 23:47:36 +0000
Message-ID: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The tray icon appears, but he according window shows:
```
file:///nix/store/s579qmf6md5nl1hyhxnm5agkl75xbgr6-syncthingtray-1.2.3/share/plasma/plasmoids/martchus.syncthingplasmoid/contents/ui/main.qml:13:34: Type FullRepresentation unavailable

file:///nix/store/s579qmf6md5nl1hyhxnm5agkl75xbgr6-syncthingtray-1.2.3/share/plasma/plasmoids/martchus.syncthingplasmoid/contents/ui/FullRepresentation.qml:16:9: Type ToolBar unavailable

file:///nix/store/s579qmf6md5nl1hyhxnm5agkl75xbgr6-syncthingtray-1.2.3/share/plasma/plasmoids/martchus.syncthingplasmoid/contents/ui/ToolBar.qml:7:1: module "martchus.syncthingplasmoid" is not installed
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install syncthingtray (through home.packages in home-manager in my case)
2. Click on the tray icon

### Expected behavior
The proper GUI with shiny buttons and stuff

### Notify maintainers
@doronbehar 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.6, NixOS, 22.11 (Raccoon), 22.11pre423448.a2a777538d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(maverick): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199596
