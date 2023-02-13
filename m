From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] GNOME updates
Date: Mon, 13 Feb 2023 01:49:48 +0000
Message-ID: <216101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216101
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR updates projects maintained by mcrha.

https://gitlab.gnome.org/GNOME/evolution/-/commits/gnome-43
https://gitlab.gnome.org/GNOME/evolution-data-server/-/commits/gnome-43
https://gitlab.gnome.org/GNOME/evolution-ews/-/commits/gnome-43
https://gitlab.gnome.org/GNOME/gnome-software/-/commits/gnome-43

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 216101` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- elementary-planner
- gnome.gnome-todo
- pantheon.elementary-tasks
- xmonad_log_applet

  46 packages built:

- adapta-gtk-theme
- almanah
- bubblemail
- calls
- chatty
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- endeavour
- evolution
- evolution-data-server (gnome.evolution-data-server)
- evolution-data-server-gtk4
- evolution-ews
- evolutionWithPlugins
- folks
- gnome-browser-connector
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-flashback
- gnome.gnome-notes
- gnome.gnome-panel
- gnome.gnome-session
- gnome.gnome-shell
- gnome.gnome-software
- gnome.gnome-terminal
- gnome.gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.system-monitor
- mojave-gtk-theme
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- vimix-gtk-themes
- whitesur-gtk-theme

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216101
base-commit: 0fdc48713303fe9a851d2abe4a5ee70f7ad181f2
