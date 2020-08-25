From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappindicator: 12.10.0 -> 12.10.1+20.10.20200706.1
Date: Tue, 25 Aug 2020 21:50:31 +0000
Message-ID: <93453.r474938088@nixpkgs.nixlore.dev>
In-Reply-To: <93453@nixpkgs.nixlore.dev>
References: <93453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93453#pullrequestreview-474938088
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/93453
3 packages failed to build:
quodlibet-full quodlibet-xine-full steam-run-native

74 packages built:
Sylk appimage-run audio-recorder autokey blueman deltachat-electron devdocs-desktop discord discord-canary discord-ptb dropbox dropbox-cli gitter gnome3.gnome-control-center networkmanagerapplet gromit-mpx gspeech gxneur handbrake hubstaff indicator-application-gtk2 indicator-application-gtk3 irccloud joplin-desktop kazam keybase-gui ledger-live-desktop libappindicator libappindicator-gtk2 marktext mate.caja-dropbox mate.mate-control-center mate.mate-polkit meteo minetime minishift modem-manager-gui mullvad-vpn notable obsidian pantheon.elementary-greeter pantheon.switchboard-plug-network pantheon.switchboard-with-plugs pantheon.wingpanel-with-indicators pasystray perl528Packages.Gtk2AppIndicator perl530Packages.Gtk2AppIndicator syncthing-gtk radiotray-ng redshift redshift-plasma-applet redshift-wlr remmina runwayml safeeyes sc-controller shutter signal-desktop skypeforlinux slack ssb-patchwork standardnotes station syncthing-tray systrayhelper tusk udiskie uget uget-integrator ulauncher unityhub wootility xflux-gui zulip
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
