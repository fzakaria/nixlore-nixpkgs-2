From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latte-dock: Error loading QML file GLIBC_2.32 not found on nixos-unstable
Date: Mon, 21 Dec 2020 11:17:50 +0000
Message-ID: <107318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107318
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Latte dock fails to load certain widgets such as application launcher and system tray.

```
Error loading QML file: file:///nix/store/f8xrqck4s606ilr6z4ldv0y4ryg9z5n3-plasma-desktop-5.18.5/share/plasma/plasmoids/org.kde.plasma.kickoff/contents/ui/Kickoff.qml:31:1: plugin cannot be loaded for module "org.kde.plasma.private.kicker": Cannot load library /nix/store/4ygjfba1634z8zavb09wj3afc9ir4zb2-plasma-workspace-5.18.5/lib/qt-5.15.0/qml/org/kde/plasma/private/kicker/libkickerplugin.so: (/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/i0031wagkhp0sh309x1c27as56l0g93x-lmdb-0.9.25/lib/liblmdb.so))
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install latte-dock and plasma from nixos-unstable channel
2. Add application launcher to latte panel and click
3. After `latte-dock --replace` the problem is resolved.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107318
