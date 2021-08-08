From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argyllcms: 2.1.2 -> 2.2.0
Date: Sun, 08 Aug 2021 23:25:30 +0000
Message-ID: <133188.c894872484@nixpkgs.nixlore.dev>
In-Reply-To: <133188@nixpkgs.nixlore.dev>
References: <133188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133188#issuecomment-894872484
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133188` at 9e9a7327 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- displaycal

  4 packages skipped due to time constraints:

- adapta-gtk-theme
- darktable
- libsForQt512.discover
- libsForQt514.discover

  57 packages built successfully:

- argyllcms
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- colord
- colord-gtk
- eolie
- fwupd
- gnome-firmware-updater
- gnome.gnome-color-manager
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-disk-utility
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gpaste
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- gnome.pomodoro
- simple-scan (gnome.simple-scan)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- monitor
- pantheon.elementary-dpms-helper
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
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
- phosh
- weston
- westonLite
- whitesur-gtk-theme
- xdg-desktop-portal-gtk
- xiccd

--------

Result of `nixpkgs-review pr 133188` at 9e9a7327 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- displaycal

  5 packages skipped due to time constraints:

- adapta-gtk-theme
- darktable
- libsForQt512.discover
- libsForQt514.discover
- phosh

  61 packages built successfully:

- argyllcms
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- colord
- colord-gtk
- diffoscope
- eolie
- fwupd
- gnome-firmware-updater
- gnome.gnome-color-manager
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-disk-utility
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-software
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gpaste
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- gnome.pomodoro
- simple-scan (gnome.simple-scan)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- monitor
- pantheon.elementary-dpms-helper
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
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
- weston
- westonLite
- whitesur-gtk-theme
- xdg-desktop-portal-gtk
- xiccd

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/graphics/argyllcms/default.nix:115:5:
```
    |
115 |     license = licenses.gpl3;
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/graphics/argyllcms/default.nix:116:5:
```
    |
116 |     maintainers = [];
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/graphics/argyllcms/default.nix:16:15:
```
   |
16 |   patches = [ ./gcc5.patch ];
   |               ^
```
