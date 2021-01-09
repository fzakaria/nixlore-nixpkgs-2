From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-5: 5.20.4 -> 5.20.5
Date: Sat, 09 Jan 2021 19:19:59 +0000
Message-ID: <108863.c757354285@nixpkgs.nixlore.dev>
In-Reply-To: <108863@nixpkgs.nixlore.dev>
References: <108863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108863#issuecomment-757354285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108863` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

80 packages marked as broken and skipped:

- libsForQt512.bluedevil
- libsForQt512.breeze-gtk
- libsForQt512.breeze-qt5
- libsForQt512.discover
- libsForQt512.kactivitymanagerd
- libsForQt512.kde-cli-tools
- libsForQt512.kde-gtk-config
- libsForQt512.kde2-decoration
- libsForQt512.kdecoration
- libsForQt512.kdenlive
- libsForQt512.kdeplasma-addons
- libsForQt512.kgamma5
- libsForQt512.khotkeys
- libsForQt512.kinfocenter
- libsForQt512.kmenuedit
- libsForQt512.krohnkite
- libsForQt512.kscreen
- libsForQt512.kscreenlocker
- libsForQt512.ksshaskpass
- libsForQt512.ksysguard
- libsForQt512.kwayland-integration
- libsForQt512.kwin
- libsForQt512.kwin-dynamic-workspaces
- libsForQt512.kwin-tiling
- libsForQt512.kwrited
- libsForQt512.libkscreen
- libsForQt512.libksysguard
- libsForQt512.milou
- libsForQt512.oxygen
- libsForQt512.plasma-desktop
- libsForQt512.plasma-integration
- libsForQt512.plasma-nm
- libsForQt512.plasma-pa
- libsForQt512.plasma-vault
- libsForQt512.plasma-workspace
- libsForQt512.polkit-kde-agent
- libsForQt512.powerdevil
- libsForQt512.sddm-kcm
- libsForQt512.spectacle
- libsForQt512.systemsettings
- libsForQt512.xdg-desktop-portal-kde
- libsForQt514.bluedevil
- libsForQt514.breeze-gtk
- libsForQt514.breeze-qt5
- libsForQt514.discover
- libsForQt514.kactivitymanagerd
- libsForQt514.kde-cli-tools
- libsForQt514.kde-gtk-config
- libsForQt514.kde2-decoration
- libsForQt514.kdecoration
- libsForQt514.kdenlive
- libsForQt514.kdeplasma-addons
- libsForQt514.kgamma5
- libsForQt514.khotkeys
- libsForQt514.kinfocenter
- libsForQt514.kmenuedit
- libsForQt514.krohnkite
- libsForQt514.kscreen
- libsForQt514.kscreenlocker
- libsForQt514.ksshaskpass
- libsForQt514.ksysguard
- libsForQt514.kwayland-integration
- libsForQt514.kwin
- libsForQt514.kwin-dynamic-workspaces
- libsForQt514.kwin-tiling
- libsForQt514.kwrited
- libsForQt514.libkscreen
- libsForQt514.milou
- libsForQt514.oxygen
- libsForQt514.plasma-desktop
- libsForQt514.plasma-integration
- libsForQt514.plasma-nm
- libsForQt514.plasma-pa
- libsForQt514.plasma-workspace
- libsForQt514.polkit-kde-agent
- libsForQt514.powerdevil
- libsForQt514.sddm-kcm
- libsForQt514.spectacle
- libsForQt514.systemsettings
- libsForQt514.xdg-desktop-portal-kde

1 package blacklisted:

- tests.nixos-functions.nixos-test

70 packages built:

- libsForQt5.kdenlive (kdeApplications.kdenlive ,libsForQt515.kdenlive)
- libsForQt5.spectacle (kdeApplications.spectacle ,libsForQt515.spectacle)
- kdev-php
- kdev-python
- kdevelop
- kdevelop-unwrapped
- plasma5.bluedevil (libsForQt5.bluedevil)
- plasma5.breeze-grub (libsForQt5.breeze-grub)
- plasma5.breeze-gtk (libsForQt5.breeze-gtk)
- plasma5.breeze-plymouth (libsForQt5.breeze-plymouth)
- plasma5.breeze-qt5 (libsForQt5.breeze-qt5)
- plasma5.discover (libsForQt5.discover)
- plasma5.kactivitymanagerd (libsForQt5.kactivitymanagerd)
- plasma5.kde-cli-tools (libsForQt5.kde-cli-tools)
- plasma5.kde-gtk-config (libsForQt5.kde-gtk-config)
- libsForQt5.kde2-decoration (libsForQt515.kde2-decoration)
- plasma5.kdecoration (libsForQt5.kdecoration)
- plasma5.kdeplasma-addons (libsForQt5.kdeplasma-addons)
- plasma5.kgamma5 (libsForQt5.kgamma5)
- plasma5.khotkeys (libsForQt5.khotkeys)
- plasma5.kinfocenter (libsForQt5.kinfocenter)
- plasma5.kmenuedit (libsForQt5.kmenuedit)
- libsForQt5.krohnkite (libsForQt515.krohnkite)
- plasma5.kscreen (libsForQt5.kscreen)
- plasma5.kscreenlocker (libsForQt5.kscreenlocker)
- plasma5.ksshaskpass (libsForQt5.ksshaskpass)
- plasma5.ksysguard (libsForQt5.ksysguard)
- plasma5.kwallet-pam (libsForQt5.kwallet-pam)
- plasma5.kwayland-integration (libsForQt5.kwayland-integration)
- plasma5.kwin (libsForQt5.kwin)
- libsForQt5.kwin-dynamic-workspaces (libsForQt515.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (libsForQt515.kwin-tiling)
- plasma5.kwrited (libsForQt5.kwrited)
- plasma5.libkscreen (libsForQt5.libkscreen)
- plasma5.libksysguard (libsForQt5.libksysguard)
- plasma5.milou (libsForQt5.milou)
- plasma5.oxygen (libsForQt5.oxygen)
- plasma5.plasma-browser-integration (libsForQt5.plasma-browser-integration)
- plasma5.plasma-desktop (libsForQt5.plasma-desktop)
- plasma5.plasma-integration (libsForQt5.plasma-integration)
- plasma5.plasma-nm (libsForQt5.plasma-nm)
- plasma5.plasma-pa (libsForQt5.plasma-pa)
- plasma5.plasma-thunderbolt (libsForQt5.plasma-thunderbolt)
- plasma5.plasma-vault (libsForQt5.plasma-vault)
- plasma5.plasma-workspace (libsForQt5.plasma-workspace)
- plasma5.plasma-workspace-wallpapers (libsForQt5.plasma-workspace-wallpapers)
- plasma5.polkit-kde-agent (libsForQt5.polkit-kde-agent)
- plasma5.powerdevil (libsForQt5.powerdevil)
- plasma5.sddm-kcm (libsForQt5.sddm-kcm)
- plasma5.systemsettings (libsForQt5.systemsettings)
- plasma5.xdg-desktop-portal-kde (libsForQt5.xdg-desktop-portal-kde)
- libsForQt512.breeze-grub
- libsForQt512.breeze-plymouth
- libsForQt512.kwallet-pam
- libsForQt512.plasma-browser-integration
- libsForQt512.plasma-thunderbolt
- libsForQt512.plasma-workspace-wallpapers
- libsForQt514.breeze-grub
- libsForQt514.breeze-plymouth
- libsForQt514.kwallet-pam
- libsForQt514.libksysguard
- libsForQt514.plasma-browser-integration
- libsForQt514.plasma-thunderbolt
- libsForQt514.plasma-vault
- libsForQt514.plasma-workspace-wallpapers
- lxqt.lxqt-config
- plasma-applet-volumewin7mixer
- plasma5.kwayland-server
- plasma5.plasma-disks
- wacomtablet
