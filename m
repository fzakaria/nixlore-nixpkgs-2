From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argyllcms: 2.1.2 -> 2.2.0
Date: Thu, 06 May 2021 09:08:16 +0000
Message-ID: <121892.c833365356@nixpkgs.nixlore.dev>
In-Reply-To: <121892@nixpkgs.nixlore.dev>
References: <121892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121892#issuecomment-833365356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121892` at 542cda1b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- displaycal
- libsForQt512.discover
- libsForQt514.discover

  3 packages skipped due to time constraints:

- adapta-gtk-theme
- darktable
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)

  60 packages built successfully:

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
- eolie
- fwupd
- gnome-firmware-updater
- gnome3.gnome-color-manager
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-disk-utility
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-settings-daemon (gnome3.gnome_settings_daemon)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-software
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gpaste
- gnome3.mutter
- pantheon.mutter (gnome3.mutter334)
- gnome3.pomodoro
- simple-scan (gnome3.simple-scan)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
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
- phosh
- weston
- westonLite
- xdg-desktop-portal-gtk
- xiccd

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/graphics/argyllcms/default.nix:121:5:
```
    |
121 |     maintainers = [];
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/graphics/argyllcms/default.nix:120:5:
```
    |
120 |     license = licenses.gpl3;
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/graphics/argyllcms/default.nix:21:15:
```
   |
21 |   patches = [ ./gcc5.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 121892` at 542cda1b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- displaycal
- libsForQt512.discover
- libsForQt514.discover

  2 packages skipped due to time constraints:

- adapta-gtk-theme
- darktable

  56 packages built successfully:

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
- gnome3.gnome-color-manager
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-disk-utility
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-settings-daemon (gnome3.gnome_settings_daemon)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gpaste
- gnome3.mutter
- pantheon.mutter (gnome3.mutter334)
- gnome3.pomodoro
- simple-scan (gnome3.simple-scan)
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
- xdg-desktop-portal-gtk
- xiccd
