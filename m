From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libappindicator: 12.10.0 -> 12.10.1.201020200706.1
Date: Tue, 25 Aug 2020 17:32:54 +0000
Message-ID: <96296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96296
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
another attempt to fix discord

closes #96246
closes #96063
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

failures broken on master
```
https://github.com/NixOS/nixpkgs/pull/96296
3 packages failed to build:
quodlibet-full quodlibet-xine-full steam-run-native

80 packages built:
Sylk appimage-run audio-recorder autokey blueman deltachat-electron devdocs-desktop discord discord-canary discord-ptb dropbox dropbox-cli gammastep gitter gnome3.gnome-control-center gnome3.networkmanagerapplet gromit-mpx gspeech gxneur handbrake hubstaff indicator-application-gtk2 indicator-application-gtk3 irccloud joplin-desktop kazam keybase-gui ledger-live-desktop libappindicator libappindicator-gtk2 marktext mate.caja-dropbox mate.mate-control-center mate.mate-polkit meteo minetime minishift modem-manager-gui molotov mullvad-vpn mycrypto notable obsidian pantheon.elementary-greeter pantheon.switchboard-plug-network pantheon.switchboard-with-plugs pantheon.wingpanel-with-indicators pasystray perl528Packages.Gtk2AppIndicator perl530Packages.Gtk2AppIndicator plexamp protonvpn-gui python27Packages.syncthing-gtk radiotray-ng redshift redshift-plasma-applet redshift-wlr remmina runwayml safeeyes sc-controller shutter signal-desktop skype slack ssb-patchwork standardnotes station syncthing-tray systrayhelper timeular tusk udiskie uget uget-integrator ulauncher unityhub wootility xflux-gui zulip
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96296
base-commit: 7db58b93d0d1d3ae0afba9b5aec67d9bd722b2f2
