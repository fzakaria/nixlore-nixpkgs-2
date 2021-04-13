From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.exo: 4.16.1 -> 4.16.2
Date: Tue, 13 Apr 2021 22:19:45 +0000
Message-ID: <119370.c819090004@nixpkgs.nixlore.dev>
In-Reply-To: <119370@nixpkgs.nixlore.dev>
References: <119370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119370#issuecomment-819090004
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119370` at 1f32dfca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- xfce.xfce4-dockbarx-plugin
- xfce.xfce4-embed-plugin
- xfce.xfce4-hardware-monitor-plugin
- xfce.xfce4_dockbarx_plugin
- xfce.xfce4_embed_plugin
- xfce.xfce4_hardware_monitor_plugin
- xmonad_log_applet_xfce

  41 packages built successfully:

- xfce.exo
- xfce.orage
- xfce.thunar (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.thunar-volman (xfce.thunar_volman)
- xfce.xfburn
- xfce.xfce4-appfinder (xfce.xfce4_appfinder)
- xfce.xfce4-battery-plugin (xfce.xfce4_battery_plugin)
- xfce.xfce4-clipman-plugin (xfce.xfce4_clipman_plugin)
- xfce.xfce4-cpufreq-plugin (xfce.xfce4_cpufreq_plugin)
- xfce.xfce4-cpugraph-plugin (xfce.xfce4_cpugraph_plugin)
- xfce.xfce4-datetime-plugin (xfce.xfce4_datetime_plugin)
- xfce.xfce4-dict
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
- xfce.xfce4-weather-plugin (xfce.xfce4_weather_plugin)
- xfce.xfce4-whiskermenu-plugin (xfce.xfce4_whiskermenu_plugin)
- xfce.xfce4-windowck-plugin (xfce.xfce4_windowck_plugin)
- xfce.xfce4-xkb-plugin (xfce.xfce4_xkb_plugin)
- xfce.xfdesktop
- xfce.xfwm4

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
--------

Result of `nixpkgs-review pr 119370` at 1f32dfca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- xfce.xfce4-dockbarx-plugin
- xfce.xfce4-embed-plugin
- xfce.xfce4-hardware-monitor-plugin
- xfce.xfce4_dockbarx_plugin
- xfce.xfce4_embed_plugin
- xfce.xfce4_hardware_monitor_plugin
- xmonad_log_applet_xfce

  41 packages built successfully:

- xfce.exo
- xfce.orage
- xfce.thunar (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.thunar-volman (xfce.thunar_volman)
- xfce.xfburn
- xfce.xfce4-appfinder (xfce.xfce4_appfinder)
- xfce.xfce4-battery-plugin (xfce.xfce4_battery_plugin)
- xfce.xfce4-clipman-plugin (xfce.xfce4_clipman_plugin)
- xfce.xfce4-cpufreq-plugin (xfce.xfce4_cpufreq_plugin)
- xfce.xfce4-cpugraph-plugin (xfce.xfce4_cpugraph_plugin)
- xfce.xfce4-datetime-plugin (xfce.xfce4_datetime_plugin)
- xfce.xfce4-dict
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
- xfce.xfce4-weather-plugin (xfce.xfce4_weather_plugin)
- xfce.xfce4-whiskermenu-plugin (xfce.xfce4_whiskermenu_plugin)
- xfce.xfce4-windowck-plugin (xfce.xfce4_windowck_plugin)
- xfce.xfce4-xkb-plugin (xfce.xfce4_xkb_plugin)
- xfce.xfdesktop
- xfce.xfwm4
