From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdeconnect is broken in 20.09
Date: Wed, 07 Oct 2020 12:27:48 +0000
Message-ID: <99951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99951
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The kdeconnect widget in the KDE panel shows:

```
Error loading QML file: file:///nix/store/78r8ihcgk25cj91d5bk8l5z6xcvxqli9-kdeconnect-1.3.5/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml:25:1: module "org.kde.kdeconnect" is not installed
```

Also, going to the "KDE Connect" panel in the KDE System Settings shows the error message `The shared library was not found.`

**Notify maintainers**

@FRidh 

**Metadata**

```
$ nixos-version 
20.09.20201006.7badbf1 (Nightingale)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99951
