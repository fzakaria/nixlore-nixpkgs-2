From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geoclue2: Use our own mozilla API key
Date: Wed, 14 Apr 2021 01:17:03 +0000
Message-ID: <119383.c819152497@nixpkgs.nixlore.dev>
In-Reply-To: <119383@nixpkgs.nixlore.dev>
References: <119383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119383#issuecomment-819152497
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119383` at 80e5df8b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- openmodelica
- xmonad_log_applet

  160 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- astroid
- balsa
- banking
- bookworm
- bubblemail
- caerbannog
- calls
- ...

  32 packages built successfully:

- clight
- gammastep
- geoclue2
- gnome3.gnome-disk-utility
- gnome3.gnome-settings-daemon (gnome3.gnome_settings_daemon)
- gnome3.gnome-weather
- gnome3.gpaste
- gnome3.mutter
- pantheon.mutter (gnome3.mutter334)
- monitor
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.pantheon-agent-geoclue2
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- redshift
- redshift-plasma-applet
- redshift-wlr
- viking
- xdg-desktop-portal
- xdg-desktop-portal-gtk

--------

Result of `nixpkgs-review pr 119383` at 80e5df8b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- openmodelica
- xmonad_log_applet

  202 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- areca
- astroid
- aws-workspaces
- azureus
- balsa
- banking
- birdfont
- ...

  31 packages built successfully:

- clight
- gammastep
- geoclue2
- gnome3.gnome-disk-utility
- gnome3.gnome-settings-daemon (gnome3.gnome_settings_daemon)
- gnome3.gnome-weather
- gnome3.gpaste
- gnome3.mutter
- pantheon.mutter (gnome3.mutter334)
- gnomeExtensions.system-monitor
- monitor
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.pantheon-agent-geoclue2
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- redshift
- redshift-plasma-applet
- redshift-wlr
- viking

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/geoclue/default.nix:112:5:
```
    |
112 |     license = licenses.lgpl2;
    |     ^
```
