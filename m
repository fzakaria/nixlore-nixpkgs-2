From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libimobiledevice: 1.3.0 -> unstable-2021-06-02
Date: Thu, 03 Jun 2021 07:39:37 +0000
Message-ID: <125470.c853653561@nixpkgs.nixlore.dev>
In-Reply-To: <125470@nixpkgs.nixlore.dev>
References: <125470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125470#issuecomment-853653561
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125470` at 0e47e049 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmonad_log_applet <https://gist.github.com/16b4517d912202806be02802ba60f82d>

  44 packages skipped due to time constraints:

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

  71 packages built successfully:

- bubblemail
- chrome-gnome-shell
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- clight
- eolie
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- folks (gnome.folks)
- gfbgraph (gnome.gfbgraph)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-contacts
- gnome.gnome-disk-utility
- gnome.gnome-maps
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

Result of `nixpkgs-review pr 125470` at 0e47e049 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  52 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- calls
- cinnamon.cinnamon-screensaver
- clementine
- clementineUnfree
- dropbox-cli
- elementary-planner
- empathy (gnome.empathy)
- evolution-ews
- ...

  73 packages built successfully:

- bubblemail
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- cinnamon.cjs
- clight
- eolie
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- folks (gnome.folks)
- gfbgraph (gnome.gfbgraph)
- gnome-online-accounts (gnome.gnome-online-accounts ,gnome.gnome_online_accounts)
- gnome.cheese
- gnome.file-roller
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
