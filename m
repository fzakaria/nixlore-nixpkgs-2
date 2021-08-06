From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.68.1 -> 1.69.1
Date: Fri, 06 Aug 2021 21:09:05 +0000
Message-ID: <132924.c894519471@nixpkgs.nixlore.dev>
In-Reply-To: <132924@nixpkgs.nixlore.dev>
References: <132924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132924#issuecomment-894519471
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132924` at fcbc80e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/1410ffd9f906c6f6d2eb9d2cb1b7ed1f>

  4 packages skipped due to time constraints:

- adapta-gtk-theme
- libsForQt512.discover
- libsForQt514.discover
- rpm-ostree

  39 packages built successfully:

- chrome-gnome-shell
- flatpak
- flatpak-builder
- gjs (gnome.gjs)
- glade (gnome.glade)
- gnome-builder
- gnome.anjuta
- gnome.gnome-books
- gnome.gnome-characters
- gnome.gnome-maps
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-software
- gnome.gnome-sound-recorder
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-weather
- gnome.gpaste
- gnome.polari
- gnome.pomodoro
- gnome.sushi
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnunet-gtk
- gtkpod
- haskellPackages.gi-ostree
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- malcontent-ui
- minishift
- ostree
- pantheon.appcenter
- pantheon.elementary-session-settings
- pantheon.sideload
- phosh
- tangram
- vala-language-server
- whitesur-gtk-theme
- xdg-desktop-portal
- xdg-desktop-portal-gtk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132924` at fcbc80e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-documents <https://gist.github.com/2c0d446924089a72c35f1f938aeb3b39>

  4 packages skipped due to time constraints:

- adapta-gtk-theme
- libsForQt512.discover
- libsForQt514.discover
- rpm-ostree

  42 packages built successfully:

- chrome-gnome-shell
- flatpak
- flatpak-builder
- foliate
- gjs (gnome.gjs)
- glade (gnome.glade)
- gnome-builder
- gnome.anjuta
- gnome.gnome-books
- gnome.gnome-characters
- gnome.gnome-maps
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-software
- gnome.gnome-sound-recorder
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-weather
- gnome.gpaste
- gnome.polari
- gnome.pomodoro
- gnome.sushi
- gnomeExtensions.drop-down-terminal
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnunet-gtk
- gtkpod
- haskellPackages.gi-ostree
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- malcontent-ui
- minishift
- ostree
- pantheon.appcenter
- pantheon.elementary-session-settings
- pantheon.sideload
- phosh
- tangram
- vala-language-server
- whitesur-gtk-theme
- xdg-desktop-portal
- xdg-desktop-portal-gtk

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
