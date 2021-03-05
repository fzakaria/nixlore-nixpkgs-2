From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] xfce: update to version 4.16
Date: Fri, 05 Mar 2021 17:39:35 +0000
Message-ID: <114567.c791574205@nixpkgs.nixlore.dev>
In-Reply-To: <114567@nixpkgs.nixlore.dev>
References: <114567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-791574205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114567` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- xfce.xfce4-embed-plugin
- xfce.xfce4-hardware-monitor-plugin
- xfce.xfce4_embed_plugin
- xfce.xfce4_hardware_monitor_plugin

  1 package failed to build and are new build failure:

- xmonad_log_applet_xfce: log was empty

57 packages built:

- lightdm_gtk_greeter
- pragha
- xfce.exo
- xfce.garcon
- xfce.gigolo
- xfce.libxfce4ui (xfce.libxfce4ui_gtk3)
- xfce.libxfce4util
- xfce.mousepad
- xfce.orage
- xfce.parole
- xfce.ristretto
- xfce.terminal (xfce.xfce4-terminal ,xfce.xfce4terminal)
- xfce.thunar (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.thunar-volman (xfce.thunar_volman)
- xfce.tumbler
- xfce.xfburn
- xfce.xfce4-appfinder (xfce.xfce4_appfinder)
- xfce.xfce4-battery-plugin (xfce.xfce4_battery_plugin)
- xfce.xfce4-clipman-plugin (xfce.xfce4_clipman_plugin)
- xfce.xfce4-cpufreq-plugin (xfce.xfce4_cpufreq_plugin)
- xfce.xfce4-cpugraph-plugin (xfce.xfce4_cpugraph_plugin)
- xfce.xfce4-datetime-plugin (xfce.xfce4_datetime_plugin)
- xfce.xfce4-dev-tools (xfce.xfce4_dev_tools)
- xfce.xfce4-dict
- xfce.xfce4-dockbarx-plugin (xfce.xfce4_dockbarx_plugin)
- xfce.xfce4-eyes-plugin (xfce.xfce4_eyes_plugin)
- xfce.xfce4-fsguard-plugin (xfce.xfce4_fsguard_plugin)
- xfce.xfce4-genmon-plugin (xfce.xfce4_genmon_plugin)
- xfce.xfce4-i3-workspaces-plugin
- xfce.xfce4-mailwatch-plugin (xfce.xfce4_mailwatch_plugin)
- xfce.xfce4-mpc-plugin (xfce.xfce4_mpc_plugin)
- xfce.xfce4-namebar-plugin (xfce.xfce4_namebar_plugin)
- xfce.xfce4-netload-plugin (xfce.xfce4_netload_plugin)
- xfce.xfce4-notes-plugin (xfce.xfce4_notes_plugin)
- xfce.xfce4notifyd (xfce.xfce4-notifyd)
- xfce.xfce4panel (xfce.xfce4-panel ,xfce.xfce4panel_gtk3)
- xfce.xfce4-power-manager (xfce.xfce4_power_manager ,xfce.xfce4_power_manager_gtk3)
- xfce.xfce4-pulseaudio-plugin (xfce.xfce4_pulseaudio_plugin)
- xfce.xfce4-screenshooter
- xfce.xfce4-sensors-plugin (xfce.xfce4_sensors_plugin)
- xfce.xfce4session (xfce.xfce4-session)
- xfce.xfce4settings (xfce.xfce4-settings)
- xfce.xfce4-systemload-plugin (xfce.xfce4_systemload_plugin)
- xfce.xfce4taskmanager (xfce.xfce4-taskmanager)
- xfce.xfce4-timer-plugin (xfce.xfce4_timer_plugin)
- xfce.xfce4-verve-plugin (xfce.xfce4_verve_plugin)
- xfce.xfce4volumed_pulse (xfce.xfce4-volumed-pulse)
- xfce.xfce4-weather-plugin (xfce.xfce4_weather_plugin)
- xfce.xfce4-whiskermenu-plugin (xfce.xfce4_whiskermenu_plugin)
- xfce.xfce4-windowck-plugin (xfce.xfce4_windowck_plugin)
- xfce.xfce4-xkb-plugin (xfce.xfce4_xkb_plugin)
- xfce.xfconf
- xfce.xfdashboard
- xfce.xfdesktop
- xfce.xfwm4

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

lightdm_gtk_greeter:

An unsuitable usage of meta.homepage got detected.
Please replace it with the actual URL to not accidentially break things when the homepage gets updated.

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/display-managers/lightdm/gtk-greeter.nix:77:5:
```
   |
77 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
