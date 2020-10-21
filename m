From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect is broken in 20.09
Date: Wed, 21 Oct 2020 18:47:19 +0000
Message-ID: <99951.c713798916@nixpkgs.nixlore.dev>
In-Reply-To: <99951@nixpkgs.nixlore.dev>
References: <99951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99951#issuecomment-713798916
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed a similar problem with the printer widget in the KDE panel:
```
Error loading QML file: file:///nix/store/4mqinkdaq1r00hqicrzwk8a3i86hyw8b-print-manager-20.08.1/share/plasma/plasmoids/org.kde.plasma.printmanager/contents/ui/printmanager.qml:64:34: Type PopupDialog unavailable
file:///nix/store/4mqinkdaq1r00hqicrzwk8a3i86hyw8b-print-manager-20.08.1/share/plasma/plasmoids/org.kde.plasma.printmanager/contents/ui/PopupDialog.qml:81:23: Type PrinterItem unavailable
file:///nix/store/4mqinkdaq1r00hqicrzwk8a3i86hyw8b-print-manager-20.08.1/share/plasma/plasmoids/org.kde.plasma.printmanager/contents/ui/PrinterItem.qml:28:1: Type PlasmaExtras.ExpandableListItem unavailable
file:///nix/store/a9q5wr6ygfkdb85lz0n37508y12a1pgn-plasma-framework-5.73.0-bin/lib/qt-5.12.7/qml/org/kde/plasma/extras/ExpandableListItem.qml:20:1: module "QtQuick" version 2.14 is not installed
```
