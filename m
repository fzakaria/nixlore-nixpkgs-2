From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: fix paths to systemd tools in vpnc-script
Date: Thu, 06 May 2021 13:30:25 +0000
Message-ID: <121917.c833524614@nixpkgs.nixlore.dev>
In-Reply-To: <121917@nixpkgs.nixlore.dev>
References: <121917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121917#issuecomment-833524614
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121917` at cb9b5689 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  124 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.akonadi-calendar
- libsForQt512.akonadiconsole
- libsForQt512.alkimia
- libsForQt512.baloo-widgets
- libsForQt512.bomber
- libsForQt512.bovo
- libsForQt512.calendarsupport
- libsForQt512.discover
- ...

  441 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- appgate-sdp
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- balsa
- ...

  12 packages built successfully:

- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connman_dmenu
- networkmanager-openconnect (gnome3.networkmanager-openconnect)
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- libsForQt5.plasma-nm (libsForQt515.plasma-nm ,plasma5Packages.plasma-nm)
- networkmanager
- openconnect (openconnect_gnutls)
- openconnect_openssl

--------

Result of `nixpkgs-review pr 121917` at cb9b5689 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  130 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome3.gnome-books
- gnome3.gnome-documents
- googleearth-pro
- libsForQt512.akonadi-calendar
- libsForQt512.akonadiconsole
- libsForQt512.alkimia
- ...

  513 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- appgate-sdp
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- ...

  12 packages built successfully:

- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connman_dmenu
- networkmanager-openconnect (gnome3.networkmanager-openconnect)
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- libsForQt5.plasma-nm (libsForQt515.plasma-nm ,plasma5Packages.plasma-nm)
- networkmanager
- openconnect (openconnect_gnutls)
- openconnect_openssl

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/openconnect/default.nix:60:5:
```
   |
60 |     license = licenses.lgpl21;
   |     ^
```
