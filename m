From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 21.1.1 -> 21.1.2
Date: Fri, 09 Jul 2021 21:32:40 +0000
Message-ID: <129759.c877467732@nixpkgs.nixlore.dev>
In-Reply-To: <129759@nixpkgs.nixlore.dev>
References: <129759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129759#issuecomment-877467732
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129759` at 3956639b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmonad_log_applet <https://gist.github.com/87d1d6d274f4c242c4fff06767918f35>

  64 packages skipped due to time constraints:

- adapta-gtk-theme
- gnome.gnome-applets
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-flashback
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gpaste
- gnome.pomodoro
- kdev-php
- kdev-python
- kdevelop-unwrapped
- ...

  51 packages built successfully:

- cage
- cagebreak
- chrome-gnome-shell
- dwl
- fuzzel
- gnome.gdm
- gnome.gnome-initial-setup
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- hikari
- labwc
- libsForQt5.kwin (libsForQt515.kwin ,plasma5Packages.kwin)
- pantheon.elementary-session-settings
- pantheon.gala
- pantheon.switchboard-plug-pantheon-shell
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
- qt-video-wlr
- river
- sway
- sway-contrib.grimshot
- sway-unwrapped
- tinywl
- waybox
- wayfire
- wayfirePlugins.wayfire (wayfireApplications-unwrapped.wayfire)
- wayfirePlugins.wf-shell (wayfireApplications-unwrapped.wayfirePlugins.wf-shell)
- wayfireApplications-unwrapped.wcm
- wbg
- wcm
- wio
- wlroots
- xwayland

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129759` at 3956639b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmonad_log_applet <https://gist.github.com/5883fce06323f877a63fdb307cbc8cce>

  65 packages skipped due to time constraints:

- adapta-gtk-theme
- gnome.gnome-applets
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-flashback
- gnome.gnome-initial-setup
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gpaste
- gnome.pomodoro
- kdev-php
- kdev-python
- ...

  54 packages built successfully:

- cage
- cagebreak
- chrome-gnome-shell
- dwl
- fuzzel
- gnome.gdm
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
- hikari
- labwc
- libsForQt5.kwin (libsForQt515.kwin ,plasma5Packages.kwin)
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.gala
- pantheon.switchboard-plug-pantheon-shell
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
- qt-video-wlr
- river
- sway
- sway-contrib.grimshot
- sway-unwrapped
- tinywl
- waybox
- wayfire
- wayfirePlugins.wayfire (wayfireApplications-unwrapped.wayfire)
- wayfirePlugins.wf-shell (wayfireApplications-unwrapped.wayfirePlugins.wf-shell)
- wayfireApplications-unwrapped.wcm
- wbg
- wcm
- wio
- wlroots
- xwayland

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
