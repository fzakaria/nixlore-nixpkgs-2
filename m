From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] plasma5: printer dialog not working
Date: Wed, 23 Sep 2020 07:19:37 +0000
Message-ID: <98536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98536
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The printer dialog in the Plasma 5 taskbar doesn't work and outputs this error message:
```
Error loading QML file: file:///nix/store/anghgivrxfzkkag6s8rkxb6dr25p29i1-print-manager-20.08.1/share/plasma/plasmoids/org.kde.plasma.printmanager/contents/ui/printmanager.qml:64:34: Type PopupDialog unavailable
file:///nix/store/anghgivrxfzkkag6s8rkxb6dr25p29i1-print-manager-20.08.1/share/plasma/plasmoids/org.kde.plasma.printmanager/contents/ui/PopupDialog.qml:81:23: Type PrinterItem unavailable
file:///nix/store/anghgivrxfzkkag6s8rkxb6dr25p29i1-print-manager-20.08.1/share/plasma/plasmoids/org.kde.plasma.printmanager/contents/ui/PrinterItem.qml:28:1: Type PlasmaExtras.ExpandableListItem unavailable
file:///nix/store/sgi7dk5siyfarhq30piyx6f7m1wpk0kc-plasma-framework-5.73.0-bin/lib/qt-5.12.7/qml/org/kde/plasma/extras/ExpandableListItem.qml:20:1: module "QtQuick" version 2.14 is not installed
```

**To Reproduce**
Steps to reproduce the behavior:
1. Enable the plasma desktop.
2. Have the printer widget in your taskbar, or add it to your desktop.

**Screenshots**
![Screenshot_20200922_092032](https://user-images.githubusercontent.com/67663538/93979201-5068b480-fd7d-11ea-9af7-90d9a3d5914a.png)

**Additional context**
This issue also happens on a newly created user with an empty home directory.

**Notify maintainers**
@ttuegel @andir @edolstra @flokli

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.7-zen1, NixOS, 20.09alpha290.3b8ddb2f1ee (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager, nixos-20.09alpha290.3b8ddb2f1ee, nixos-unstable-21.03pre244365.06b27898a45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:plasma5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98536
