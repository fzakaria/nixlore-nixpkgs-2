From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.09] Staging
Date: Mon, 28 Jun 2021 00:42:38 +0000
Message-ID: <128315.c869254732@nixpkgs.nixlore.dev>
In-Reply-To: <128315@nixpkgs.nixlore.dev>
References: <128315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128315#issuecomment-869254732
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128315` at 9ae1d98b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- asymptote
- autotrace
- betterlockscreen
- bomi
- bookworm
- devede
- gnome3.gnome-boxes
- gopro
- i3lock-fancy
- invoice2data
- k9copy
- split2flac

  2 packages failed to build:

- python38Packages.pythonmagick <https://gist.github.com/a1ca72d51266179447d2c3b232e24a56>
- synfigstudio <https://gist.github.com/0ff0ffc0c4e642b5ad4cad524008ffb3>

  557 packages skipped due to time constraints:

- abiword
- adapta-gtk-theme
- almanah
- apostrophe
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- awesome (awesome-4-0)
- ...

  56 packages built successfully:

- asc-key-to-qr-code-gif
- blockhash
- brasero-original
- dhcp
- docbook2odf
- dvdauthor
- dvdbackup
- fbida
- fgallery
- fontpreview
- geoclue2
- glib-networking (gnome3.glib-networking ,gnome3.glib_networking)
- gnome3.gnome-clocks
- gnome3.gnome-settings-daemon (gnome3.gnome_settings_daemon)
- tracker (gnome3.tracker)
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imagemagick_light
- kdeApplications.kcalutils
- kdeApplications.libkdegames
- libsForQt5.kdelibs4support (kdeFrameworks.kdelibs4support ,libsForQt515.kdelibs4support)
- libnma
- libproxy
- plasma5.kscreenlocker (libsForQt5.kscreenlocker)
- libsForQt512.kdelibs4support
- libsForQt512.kscreenlocker
- libsForQt514.kdelibs4support
- libsForQt514.kscreenlocker
- libwmf
- networkmanager
- networkmanager_dmenu
- noteshrink
- optar
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-power
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- perl532Packages.PerlMagick
- pipework
- protonvpn-gui
- python37Packages.pywal
- python38Packages.python-dbusmock
- pywal (python38Packages.pywal)
- recoverjpeg
- shutter
- stm32cubemx
- swaylock-fancy
- timelapse-deflicker
- variety
- wpgtk
- xfce.xfce4panel (xfce.xfce4-panel ,xfce.xfce4panel_gtk3)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128315` at 9ae1d98b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- autotrace
- bomi
- invoice2data
- k9copy

  1 package failed to build:

- synfigstudio <https://gist.github.com/9801785b5df900019967a05c858588f3>

  664 packages skipped due to time constraints:

- Sylk
- abiword
- adapta-gtk-theme
- almanah
- apostrophe
- appimage-run
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- ...

  62 packages built successfully:

- asc-key-to-qr-code-gif
- betterlockscreen
- blockhash
- brasero-original
- devede
- dhcp
- docbook2odf
- dvdauthor
- fbida
- fgallery
- fontpreview
- geoclue2
- glib-networking (gnome3.glib-networking ,gnome3.glib_networking)
- gnome3.gnome-clocks
- gnome3.gnome-settings-daemon (gnome3.gnome_settings_daemon)
- pantheon.mutter (gnome3.mutter334)
- tracker (gnome3.tracker)
- gopro
- i3lock-fancy
- i3lock-pixeled
- imagemagick
- imagemagickBig
- imagemagick_light
- libsForQt5.kdelibs4support (kdeFrameworks.kdelibs4support ,libsForQt515.kdelibs4support)
- ledger-live-desktop
- libnma
- libproxy
- libsForQt514.kdelibs4support
- libwmf
- networkmanager
- networkmanager098
- networkmanager_dmenu
- nixos-icons
- noteshrink
- optar
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-session
- pdf-redact-tools
- pdf2odt
- pdfsandwich
- perl532Packages.PerlMagick
- pipework
- pywal (python38Packages.pywal)
- recoverjpeg
- shutter
- soulseekqt
- stm32cubemx
- swaylock-fancy
- timelapse-deflicker
- xfce.xfce4panel (xfce.xfce4-panel ,xfce.xfce4panel_gtk3)
- xscast

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
