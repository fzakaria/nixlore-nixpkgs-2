From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.21.1 -> 5.21.3
Date: Mon, 29 Mar 2021 06:26:02 +0000
Message-ID: <117921.c809105598@nixpkgs.nixlore.dev>
In-Reply-To: <117921@nixpkgs.nixlore.dev>
References: <117921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117921#issuecomment-809105598
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117921` at 318a4f02 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  92 packages marked as broken and skipped:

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
- ...

  2 packages failed to build:

- libsForQt514.libksysguard <https://gist.github.com/dce165b8e42381c5d596ed6800079d1f>
- libsForQt514.plasma-vault <https://gist.github.com/7df6929034e050e160be2f15aa6b5e2b>

  28 packages skipped due to time constraints:

- digikam
- kdev-php
- kdev-python
- kdevelop-unwrapped
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kinfocenter (libsForQt515.kinfocenter ,plasma5Packages.kinfocenter)
- libsForQt5.kmenuedit (libsForQt515.kmenuedit ,plasma5Packages.kmenuedit)
- ...

  38 packages built successfully:

- libsForQt5.bluedevil (libsForQt515.bluedevil ,plasma5Packages.bluedevil)
- libsForQt5.breeze-grub (libsForQt515.breeze-grub ,plasma5Packages.breeze-grub)
- libsForQt5.breeze-gtk (libsForQt515.breeze-gtk ,plasma5Packages.breeze-gtk)
- libsForQt5.breeze-plymouth (libsForQt515.breeze-plymouth ,plasma5Packages.breeze-plymouth)
- libsForQt5.breeze-qt5 (libsForQt515.breeze-qt5 ,plasma5Packages.breeze-qt5)
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.kactivitymanagerd (libsForQt515.kactivitymanagerd ,plasma5Packages.kactivitymanagerd)
- libsForQt5.kde-gtk-config (libsForQt515.kde-gtk-config ,plasma5Packages.kde-gtk-config)
- libsForQt5.kde2-decoration (libsForQt515.kde2-decoration ,plasma5Packages.kde2-decoration)
- libsForQt5.kdecoration (libsForQt515.kdecoration ,plasma5Packages.kdecoration)
- libsForQt5.kgamma5 (libsForQt515.kgamma5 ,plasma5Packages.kgamma5)
- libsForQt5.kscreen (libsForQt515.kscreen ,plasma5Packages.kscreen)
- libsForQt5.kscreenlocker (libsForQt515.kscreenlocker ,plasma5Packages.kscreenlocker)
- libsForQt5.ksshaskpass (libsForQt515.ksshaskpass ,plasma5Packages.ksshaskpass)
- libsForQt5.kwallet-pam (libsForQt515.kwallet-pam ,plasma5Packages.kwallet-pam)
- libsForQt5.kwayland-integration (libsForQt515.kwayland-integration ,plasma5Packages.kwayland-integration)
- libsForQt5.kwayland-server (libsForQt515.kwayland-server ,plasma5Packages.kwayland-server)
- libsForQt5.kwin (libsForQt515.kwin ,plasma5Packages.kwin)
- libsForQt5.kwrited (libsForQt515.kwrited ,plasma5Packages.kwrited)
- libsForQt5.libkscreen (libsForQt515.libkscreen ,plasma5Packages.libkscreen)
- libsForQt5.milou (libsForQt515.milou ,plasma5Packages.milou)
- libsForQt5.plasma-integration (libsForQt515.plasma-integration ,plasma5Packages.plasma-integration)
- libsForQt5.plasma-pa (libsForQt515.plasma-pa ,plasma5Packages.plasma-pa)
- libsForQt5.plasma-thunderbolt (libsForQt515.plasma-thunderbolt ,plasma5Packages.plasma-thunderbolt)
- libsForQt5.plasma-workspace-wallpapers (libsForQt515.plasma-workspace-wallpapers ,plasma5Packages.plasma-workspace-wallpapers)
- libsForQt5.polkit-kde-agent (libsForQt515.polkit-kde-agent ,plasma5Packages.polkit-kde-agent)
- libsForQt5.sddm-kcm (libsForQt515.sddm-kcm ,plasma5Packages.sddm-kcm)
- libsForQt5.spectacle (libsForQt515.spectacle ,plasma5Packages.spectacle)
- libsForQt5.xdg-desktop-portal-kde (libsForQt515.xdg-desktop-portal-kde ,plasma5Packages.xdg-desktop-portal-kde)
- libsForQt512.breeze-grub
- libsForQt512.breeze-plymouth
- libsForQt512.plasma-workspace-wallpapers
- libsForQt514.breeze-grub
- libsForQt514.breeze-plymouth
- libsForQt514.kwallet-pam
- libsForQt514.plasma-thunderbolt
- libsForQt514.plasma-workspace-wallpapers
- plasma-applet-volumewin7mixer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117921` at 318a4f02 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  92 packages marked as broken and skipped:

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
- ...

  2 packages failed to build:

- libsForQt514.libksysguard <https://gist.github.com/ddf1ab0606fb2c248637cbba85b15b96>
- libsForQt514.plasma-vault <https://gist.github.com/678e84b9a39337c584891b07b8768277>

  27 packages skipped due to time constraints:

- digikam
- kdev-php
- kdev-python
- kdevelop
- kdevelop-unwrapped
- libsForQt5.kde-cli-tools (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.khotkeys (libsForQt515.khotkeys ,plasma5Packages.khotkeys)
- libsForQt5.kinfocenter (libsForQt515.kinfocenter ,plasma5Packages.kinfocenter)
- ...

  40 packages built successfully:

- libsForQt5.bluedevil (libsForQt515.bluedevil ,plasma5Packages.bluedevil)
- libsForQt5.breeze-grub (libsForQt515.breeze-grub ,plasma5Packages.breeze-grub)
- libsForQt5.breeze-gtk (libsForQt515.breeze-gtk ,plasma5Packages.breeze-gtk)
- libsForQt5.breeze-plymouth (libsForQt515.breeze-plymouth ,plasma5Packages.breeze-plymouth)
- libsForQt5.breeze-qt5 (libsForQt515.breeze-qt5 ,plasma5Packages.breeze-qt5)
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.kactivitymanagerd (libsForQt515.kactivitymanagerd ,plasma5Packages.kactivitymanagerd)
- libsForQt5.kde-gtk-config (libsForQt515.kde-gtk-config ,plasma5Packages.kde-gtk-config)
- libsForQt5.kde2-decoration (libsForQt515.kde2-decoration ,plasma5Packages.kde2-decoration)
- libsForQt5.kdecoration (libsForQt515.kdecoration ,plasma5Packages.kdecoration)
- libsForQt5.kgamma5 (libsForQt515.kgamma5 ,plasma5Packages.kgamma5)
- libsForQt5.kscreen (libsForQt515.kscreen ,plasma5Packages.kscreen)
- libsForQt5.kscreenlocker (libsForQt515.kscreenlocker ,plasma5Packages.kscreenlocker)
- libsForQt5.ksshaskpass (libsForQt515.ksshaskpass ,plasma5Packages.ksshaskpass)
- libsForQt5.kwallet-pam (libsForQt515.kwallet-pam ,plasma5Packages.kwallet-pam)
- libsForQt5.kwayland-integration (libsForQt515.kwayland-integration ,plasma5Packages.kwayland-integration)
- libsForQt5.kwayland-server (libsForQt515.kwayland-server ,plasma5Packages.kwayland-server)
- libsForQt5.kwin (libsForQt515.kwin ,plasma5Packages.kwin)
- libsForQt5.kwrited (libsForQt515.kwrited ,plasma5Packages.kwrited)
- libsForQt5.libkscreen (libsForQt515.libkscreen ,plasma5Packages.libkscreen)
- libsForQt5.milou (libsForQt515.milou ,plasma5Packages.milou)
- libsForQt5.oxygen (libsForQt515.oxygen ,plasma5Packages.oxygen)
- libsForQt5.plasma-integration (libsForQt515.plasma-integration ,plasma5Packages.plasma-integration)
- libsForQt5.plasma-pa (libsForQt515.plasma-pa ,plasma5Packages.plasma-pa)
- libsForQt5.plasma-thunderbolt (libsForQt515.plasma-thunderbolt ,plasma5Packages.plasma-thunderbolt)
- libsForQt5.plasma-workspace-wallpapers (libsForQt515.plasma-workspace-wallpapers ,plasma5Packages.plasma-workspace-wallpapers)
- libsForQt5.polkit-kde-agent (libsForQt515.polkit-kde-agent ,plasma5Packages.polkit-kde-agent)
- libsForQt5.sddm-kcm (libsForQt515.sddm-kcm ,plasma5Packages.sddm-kcm)
- libsForQt5.spectacle (libsForQt515.spectacle ,plasma5Packages.spectacle)
- libsForQt5.xdg-desktop-portal-kde (libsForQt515.xdg-desktop-portal-kde ,plasma5Packages.xdg-desktop-portal-kde)
- libsForQt512.breeze-grub
- libsForQt512.breeze-plymouth
- libsForQt512.plasma-workspace-wallpapers
- libsForQt514.breeze-grub
- libsForQt514.breeze-plymouth
- libsForQt514.kwallet-pam
- libsForQt514.plasma-thunderbolt
- libsForQt514.plasma-workspace-wallpapers
- lxqt.lxqt-config
- plasma-applet-volumewin7mixer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
