From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.22.3 -> 5.22.4
Date: Thu, 05 Aug 2021 14:51:22 +0000
Message-ID: <132773.c893522589@nixpkgs.nixlore.dev>
In-Reply-To: <132773@nixpkgs.nixlore.dev>
References: <132773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132773#issuecomment-893522589
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132773` at 167b6f77 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  162 packages skipped due to time constraints:

- digikam
- kdev-php
- kdev-python
- kdevelop-unwrapped
- libsForQt5.bluedevil (libsForQt515.bluedevil ,plasma5Packages.bluedevil)
- libsForQt5.breeze-grub (libsForQt515.breeze-grub ,plasma5Packages.breeze-grub)
- libsForQt5.breeze-gtk (libsForQt515.breeze-gtk ,plasma5Packages.breeze-gtk)
- libsForQt5.breeze-plymouth (libsForQt515.breeze-plymouth ,plasma5Packages.breeze-plymouth)
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt5.kactivitymanagerd (libsForQt515.kactivitymanagerd ,plasma5Packages.kactivitymanagerd)
- ...

  7 packages built successfully:

- libsForQt5.breeze-qt5 (libsForQt515.breeze-qt5 ,plasma5Packages.breeze-qt5)
- libsForQt5.kde2-decoration (libsForQt515.kde2-decoration ,plasma5Packages.kde2-decoration)
- libsForQt5.kdecoration (libsForQt515.kdecoration ,plasma5Packages.kdecoration)
- libsForQt5.kscreenlocker (libsForQt515.kscreenlocker ,plasma5Packages.kscreenlocker)
- libsForQt5.layer-shell-qt (libsForQt515.layer-shell-qt ,plasma5Packages.layer-shell-qt)
- libsForQt5.libkscreen (libsForQt515.libkscreen ,plasma5Packages.libkscreen)
- libsForQt5.libksysguard (libsForQt515.libksysguard ,plasma5Packages.libksysguard)

--------

Result of `nixpkgs-review pr 132773` at 167b6f77 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- libsForQt512.kdecoration <https://gist.github.com/2fdf595f09b312ee4daa48c34647db0e>
- libsForQt512.kwayland-server <https://gist.github.com/438316f89cddaabdb59034d5943c9069>
- libsForQt512.layer-shell-qt <https://gist.github.com/e2b159e9738f2d4762f370323002889e>
- libsForQt512.libkscreen <https://gist.github.com/28ef641750fed47910edb1fe0e3969e4>
- libsForQt514.kdecoration <https://gist.github.com/fbbb81b3ce108acd4b272c5937448532>
- libsForQt514.kwayland-server <https://gist.github.com/80fa5b575fed392eed91ab2484e377b6>
- libsForQt514.layer-shell-qt <https://gist.github.com/bce53a0b18ee02c02f322392dfc53743>
- libsForQt514.libkscreen <https://gist.github.com/6de9caaa4424fc7760671f03b878c849>

  150 packages skipped due to time constraints:

- digikam
- haruna
- index-fm
- kdev-php
- kdev-python
- kdevelop
- kdevelop-unwrapped
- libsForQt5.bluedevil (libsForQt515.bluedevil ,plasma5Packages.bluedevil)
- libsForQt5.breeze-gtk (libsForQt515.breeze-gtk ,plasma5Packages.breeze-gtk)
- libsForQt5.breeze-plymouth (libsForQt515.breeze-plymouth ,plasma5Packages.breeze-plymouth)
- ...

  17 packages built successfully:

- libsForQt5.applet-window-buttons (libsForQt515.applet-window-buttons ,plasma5Packages.applet-window-buttons)
- libsForQt5.breeze-grub (libsForQt515.breeze-grub ,plasma5Packages.breeze-grub)
- libsForQt5.breeze-qt5 (libsForQt515.breeze-qt5 ,plasma5Packages.breeze-qt5)
- libsForQt5.kde2-decoration (libsForQt515.kde2-decoration ,plasma5Packages.kde2-decoration)
- libsForQt5.kdecoration (libsForQt515.kdecoration ,plasma5Packages.kdecoration)
- libsForQt5.kscreenlocker (libsForQt515.kscreenlocker ,plasma5Packages.kscreenlocker)
- libsForQt5.kwayland-server (libsForQt515.kwayland-server ,plasma5Packages.kwayland-server)
- libsForQt5.layer-shell-qt (libsForQt515.layer-shell-qt ,plasma5Packages.layer-shell-qt)
- libsForQt5.libkscreen (libsForQt515.libkscreen ,plasma5Packages.libkscreen)
- libsForQt5.libksysguard (libsForQt515.libksysguard ,plasma5Packages.libksysguard)
- libsForQt5.plasma-workspace-wallpapers (libsForQt515.plasma-workspace-wallpapers ,plasma5Packages.plasma-workspace-wallpapers)
- libsForQt512.breeze-grub
- libsForQt512.breeze-plymouth
- libsForQt512.plasma-workspace-wallpapers
- libsForQt514.breeze-grub
- libsForQt514.breeze-plymouth
- libsForQt514.plasma-workspace-wallpapers

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
