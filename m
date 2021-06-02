From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusbmuxd, usbmuxd: bump to latest git revisions
Date: Wed, 02 Jun 2021 19:12:20 +0000
Message-ID: <125409.c853316286@nixpkgs.nixlore.dev>
In-Reply-To: <125409@nixpkgs.nixlore.dev>
References: <125409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125409#issuecomment-853316286
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125409` at 752be7c6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmonad_log_applet <https://gist.github.com/77d04af7b689c6355a0a2c504a3b68da>

  45 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- calls
- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- cinnamon.cjs
- clementine
- empathy (gnome.empathy)
- evolution
- evolution-ews
- ...

  72 packages built successfully:

- bubblemail
- chrome-gnome-shell
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- clight
- droidcam
- eolie
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- folks (gnome.folks)
- gfbgraph (gnome.gfbgraph)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-maps
- gnome.gnome-music
- gnome.gnome-online-miners
- gnome.gnome-panel
- gnome.gnome-power-manager
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- libzapojit (gnome.libzapojit)
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- gnome.nautilus
- gnome.nautilus-python
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- ideviceinstaller
- idevicerestore
- ifuse
- kgx
- libgpod
- libimobiledevice
- libusbmuxd
- mailnagWithPlugins
- pantheon.elementary-dpms-helper
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
- pantheon.extra-elementary-contracts
- pantheon.gala
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- phoc
- power-profiles-daemon
- rabbitvcs
- upower
- usbmuxd
- xfce.xfce4-weather-plugin (xfce.xfce4_weather_plugin)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125409` at 752be7c6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- calls
- cinnamon.cinnamon-screensaver
- clementine
- clementineUnfree
- dropbox-cli
- elementary-planner
- empathy (gnome.empathy)
- evolution
- ...

  77 packages built successfully:

- bubblemail
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- cinnamon.cjs
- clight
- droidcam
- eolie
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- folks (gnome.folks)
- gfbgraph (gnome.gfbgraph)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-maps
- gnome.gnome-online-miners
- gnome.gnome-power-manager
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- grilo-plugins (gnome.grilo-plugins)
- libgdata (gnome.libgdata)
- libzapojit (gnome.libzapojit)
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- gnome.nautilus
- gnome.nautilus-python
- gnome.totem
- tracker-miners (gnome.tracker-miners)
- gvfs (gnome2.gvfs)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
- ideviceinstaller
- idevicerestore
- ifuse
- kgx
- libgpod
- libimobiledevice
- libusbmuxd
- mailnagWithPlugins
- pantheon.elementary-dpms-helper
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
- pantheon.extra-elementary-contracts
- pantheon.gala
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- phoc
- power-profiles-daemon
- rabbitvcs
- upower
- usbmuxd
- xfce.xfce4-weather-plugin (xfce.xfce4_weather_plugin)
