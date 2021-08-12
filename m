From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gusb: 0.3.5 -> 0.3.7
Date: Thu, 12 Aug 2021 00:53:24 +0000
Message-ID: <133521.c897263205@nixpkgs.nixlore.dev>
In-Reply-To: <133521@nixpkgs.nixlore.dev>
References: <133521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133521#issuecomment-897263205
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133521` at 22f7e083 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- fprintd-tod <https://gist.github.com/667b6465cfff9700738196ed0d081823>

  7 packages skipped due to time constraints:

- adapta-gtk-theme
- darktable
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt512.discover
- libsForQt514.discover
- pantheon.elementary-greeter
- phosh

  67 packages built successfully:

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
- fprintd
- fwupd
- gnome-firmware-updater
- gnome-multi-writer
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
- gnomeExtensions.system-monitor
- gusb
- libfprint
- libfprint-2-tod1-goodix
- libfprint-2-tod1-vfs0090
- libfprint-tod
- monitor
- pantheon.elementary-dpms-helper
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
- vimix-gtk-themes
- weston
- westonLite
- whitesur-gtk-theme
- xdg-desktop-portal-gtk
- xiccd

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gusb/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/gusb/default.nix:47:5:
```
   |
47 |     license = licenses.lgpl21;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133521` at 22f7e083 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- fprintd-tod <https://gist.github.com/4ea84dbcbdf34fdf6c2d4da169a98b73>
- libfprint-2-tod1-goodix <https://gist.github.com/cf1b5ee3416aadb205c9d1d8bd2b88d9>

  6 packages skipped due to time constraints:

- adapta-gtk-theme
- darktable
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- libsForQt512.discover
- libsForQt514.discover
- pantheon.elementary-session-settings

  61 packages built successfully:

- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- colord
- colord-gtk
- eolie
- fprintd
- fwupd
- gnome-firmware-updater
- gnome-multi-writer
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
- gusb
- libfprint
- libfprint-2-tod1-vfs0090
- libfprint-tod
- monitor
- pantheon.elementary-dpms-helper
- pantheon.elementary-greeter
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
- vimix-gtk-themes
- weston
- westonLite
- whitesur-gtk-theme
- xdg-desktop-portal-gtk
- xiccd

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
