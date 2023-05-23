From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libxfce4ui, xfce4-panel: 4.18.3 -> 4.18.4
Date: Tue, 23 May 2023 03:33:23 +0000
Message-ID: <233536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233536
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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

Result of `nixpkgs-review pr 233536 --extra-nixpkgs-config '{ allowBroken = false; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- xfce.thunar-bare
- xfce.xfce4-embed-plugin
- xfce.xfce4-namebar-plugin
- xmonad_log_applet_xfce

  88 packages built:

- xfce.exo
- xfce.exo.dev
- xfce.garcon
- xfce.garcon.dev
- xfce.libxfce4ui
- xfce.libxfce4ui.dev
- xfce.orage
- xfce.orage.dev
- xfce.parole
- xfce.parole.dev
- xfce.ristretto
- xfce.ristretto.dev
- xfce.thunar
- xfce.thunar-archive-plugin
- xfce.thunar-archive-plugin.dev
- xfce.thunar-dropbox-plugin
- xfce.thunar-media-tags-plugin
- xfce.thunar-media-tags-plugin.dev
- xfce.thunar-volman
- xfce.thunar-volman.dev
- xfce.thunar.dev
- xfce.xfburn
- xfce.xfburn.dev
- xfce.xfce4-appfinder
- xfce.xfce4-appfinder.dev
- xfce.xfce4-battery-plugin
- xfce.xfce4-battery-plugin.dev
- xfce.xfce4-clipman-plugin
- xfce.xfce4-clipman-plugin.dev
- xfce.xfce4-cpufreq-plugin
- xfce.xfce4-cpufreq-plugin.dev
- xfce.xfce4-cpugraph-plugin
- xfce.xfce4-cpugraph-plugin.dev
- xfce.xfce4-datetime-plugin
- xfce.xfce4-datetime-plugin.dev
- xfce.xfce4-dict
- xfce.xfce4-dict.dev
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4-eyes-plugin
- xfce.xfce4-fsguard-plugin
- xfce.xfce4-genmon-plugin
- xfce.xfce4-i3-workspaces-plugin
- xfce.xfce4-mailwatch-plugin
- xfce.xfce4-mpc-plugin
- xfce.xfce4-netload-plugin
- xfce.xfce4-netload-plugin.dev
- xfce.xfce4-notes-plugin
- xfce.xfce4-notifyd
- xfce.xfce4-notifyd.dev
- xfce.xfce4-panel
- xfce.xfce4-panel-profiles
- xfce.xfce4-panel-profiles.dev
- xfce.xfce4-panel.dev
- xfce.xfce4-power-manager
- xfce.xfce4-power-manager.dev
- xfce.xfce4-pulseaudio-plugin
- xfce.xfce4-pulseaudio-plugin.dev
- xfce.xfce4-screensaver
- xfce.xfce4-screensaver.dev
- xfce.xfce4-screenshooter
- xfce.xfce4-screenshooter.dev
- xfce.xfce4-sensors-plugin
- xfce.xfce4-session
- xfce.xfce4-session.dev
- xfce.xfce4-settings
- xfce.xfce4-settings.dev
- xfce.xfce4-systemload-plugin
- xfce.xfce4-taskmanager
- xfce.xfce4-taskmanager.dev
- xfce.xfce4-terminal
- xfce.xfce4-terminal.dev
- xfce.xfce4-time-out-plugin
- xfce.xfce4-time-out-plugin.dev
- xfce.xfce4-timer-plugin
- xfce.xfce4-verve-plugin
- xfce.xfce4-verve-plugin.dev
- xfce.xfce4-weather-plugin
- xfce.xfce4-whiskermenu-plugin
- xfce.xfce4-whiskermenu-plugin.dev
- xfce.xfce4-windowck-plugin
- xfce.xfce4-xkb-plugin
- xfce.xfce4-xkb-plugin.dev
- xfce.xfdashboard
- xfce.xfdashboard.dev
- xfce.xfdesktop
- xfce.xfdesktop.dev
- xfce.xfwm4
- xfce.xfwm4.dev

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233536
base-commit: b956863fd33aeb2419bc3bc88339c81512653f39
