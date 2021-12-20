From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE clipboard manager crashes
Date: Mon, 20 Dec 2021 12:27:09 +0000
Message-ID: <147179.c997880378@nixpkgs.nixlore.dev>
In-Reply-To: <147179@nixpkgs.nixlore.dev>
References: <147179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147179#issuecomment-997880378
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error persists on 5.23.4:

```
file:///nix/store/6188c23yxra6617y8fixs8vxzqxr9gs0-plasma-workspace-5.23.4/share/plasma/plasmoids/org.kde.plasma.clipboard/contents/ui/clipboard.qml:111:13: Type BarcodePage unavailable

file:///nix/store/6188c23yxra6617y8fixs8vxzqxr9gs0-plasma-workspace-5.23.4/share/plasma/plasmoids/org.kde.plasma.clipboard/contents/ui/BarcodePage.qml:15:1: plugin cannot be loaded for module "org.kde.prison": Cannot load library /nix/store/3r4c3r7dbi3pn4lg40hsprpd2jjbygwy-prison-5.87.0/lib/qt-5.15.3/qml/org/kde/prison/libprisonquickplugin.so: (/nix/store/3r4c3r7dbi3pn4lg40hsprpd2jjbygwy-prison-5.87.0/lib/qt-5.15.3/qml/org/kde/prison/libprisonquickplugin.so: undefined symbol: _ZN6Prison15AbstractBarcode7setDataERK10QByteArray)
```

Perhaps related:
- https://bugs.gentoo.org/726514
- https://bugs.kde.org/show_bug.cgi?id=422308
