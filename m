From: "birlorg" <birlorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QA ISO images
Date: Sun, 11 Oct 2020 02:49:56 +0000
Message-ID: <99648.c706641386@nixpkgs.nixlore.dev>
In-Reply-To: <99648@nixpkgs.nixlore.dev>
References: <99648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-706641386
X-GitHub-Login: birlorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything below is from the booted nixOS ISO image (not booted from the internal hard drive):

# KWallet

Kwallet seems to work OK. I had to "force close".  I've never used Kwallet before, but I could create a wallet, create a password int he wallet save it all, close Kwallet, open the wallet and view my password.

# Keyboard Layout

Keyboard Layout Config: via plasma's system settings I changed to English UK, applied and the changes took effect in the desktop, but did not take effect in the console.

# wallpaper

Wasn't on your list, but my Plasma ISO does not use the NixOS wallpaper or logo anywhere within Plasma.  The default wallpaper (desktop background) image is labeled "Next"

# Printers

I don't have a printer around, but launching the printer config dialog I get a box saying: "Print Service is Unavailable, Bad File Descriptor"

If I click the printer icon on the bottom right, I get a nix store error: "Error loading QML file: then a nix store path ending in "printmanager.qml"  looks like it's trying to load from package "printmanager-20.08.1"

full error:

```
Error loading QML file: file:///nix/store/5byybbmrl6x408ykwg46xb49jxszb47b-print-manager-20.08.1/share/plasma/plasmoids/org.kde.plasma.printmanager/contents/ui/printmanager.qml:64:34: Type PopupDialog unavailable
file:///nix/store/5byybbmrl6x408ykwg46xb49jxszb47b-print-manager-20.08.1/share/plasma/plasmoids/org.kde.plasma.printmanager/contents/ui/PopupDialog.qml:81:23: Type PrinterItem unavailable
file:///nix/store/5byybbmrl6x408ykwg46xb49jxszb47b-print-manager-20.08.1/share/plasma/plasmoids/org.kde.plasma.printmanager/contents/ui/PrinterItem.qml:28:1: Type PlasmaExtras.ExpandableListItem unavailable
file:///nix/store/79fasdyzfj50ybrygl90qy0aj8i3j2wb-plasma-framework-5.73.0-bin/lib/qt-5.12.7/qml/org/kde/plasma/extras/ExpandableListItem.qml:20:1: module "QtQuick" version 2.14 is not installed
```

# Users

There doesn't appear to be a way to add/switch users from within KDE, while booted from the ISO.  

# Conclusion

I've never really used KDE/Plasma before, so I have no idea what I'm doing.  Overall it all seemed to work. I pushed a bunch of buttons and generally tried to mess things up.

Again, everything above was done from the live ISO, not booted from the HDD.

I won't test the gnome image, my inet isn't capable of downloading 2 ISO's in the same month.
