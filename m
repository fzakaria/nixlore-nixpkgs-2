From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] xfce: update to version 4.16
Date: Sat, 27 Feb 2021 23:22:07 +0000
Message-ID: <114567.c787202990@nixpkgs.nixlore.dev>
In-Reply-To: <114567@nixpkgs.nixlore.dev>
References: <114567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-787202990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114567` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- xfce.xfce4-embed-plugin
- xfce.xfce4-hardware-monitor-plugin
- xfce.xfce4-vala-panel-appmenu-plugin
- xfce.xfce4_embed_plugin
- xfce.xfce4_hardware_monitor_plugin

  1 package failed to build and are new build failure:

- xmonad_log_applet_xfce: plain log <https://termbin.com/nktu>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/8623029c7ff4d49876bc941fd1b6f59e/raw/index.html>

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

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/display-managers/lightdm/gtk-greeter.nix:76:5:
```
   |
76 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/display-managers/lightdm/gtk-greeter.nix:77:5:
```
   |
77 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.exo:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.garcon:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.gigolo:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.libxfce4ui:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.libxfce4util:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.mousepad:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.orage:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/applications/orage/default.nix:47:3:
```
   |
47 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.parole:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.ristretto:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `automakeAddFlags`.
Near pkgs/desktops/xfce/applications/ristretto/default.nix:1:21:
```
  |
1 | { mkXfceDerivation, automakeAddFlags, gtk3, glib, libexif
  |                     ^
```
xfce.terminal:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.thunar-archive-plugin:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.thunar-dropbox-plugin:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix:42:5:
```
   |
42 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.thunar:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/core/thunar/default.nix:48:5:
```
   |
48 |     ./thunarx_plugins_directory.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

xfce.thunar-volman:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.tumbler:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `libjpeg`.
Near pkgs/desktops/xfce/core/tumbler/default.nix:8:3:
```
  |
8 | , libjpeg
  |   ^
```
xfce.xfburn:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/xfce/mkXfceDerivation.nix:51:7:
```
   |
51 |       license = licenses.gpl2; # some libraries are under LGPLv2+
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-appfinder:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-battery-plugin:

warning: attribute-typo
A likely typo in `rev-prefix` argument was found, did you mean `prefix`?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-clipman-plugin:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-cpufreq-plugin:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-cpugraph-plugin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-cpugraph-plugin/default.nix:59:5:
```
   |
59 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-datetime-plugin:

warning: attribute-typo
A likely typo in `rev-prefix` argument was found, did you mean `prefix`?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

xfce.xfce4-dev-tools:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-dict:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/applications/xfce4-dict/default.nix:10:15:
```
   |
10 |   patches = [ ./configure-gio.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md

xfce.xfce4-eyes-plugin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-eyes-plugin/default.nix:49:5:
```
   |
49 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-fsguard-plugin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-fsguard-plugin/default.nix:49:5:
```
   |
49 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-genmon-plugin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-genmon-plugin/default.nix:47:5:
```
   |
47 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-mailwatch-plugin:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix:41:5:
```
   |
41 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-mpc-plugin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix:41:5:
```
   |
41 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-namebar-plugin:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'var dirs = Environment.get_system_data_dirs()' doesn't match anything in file 'src/preferences.vala'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'var dirs = Environment.get_system_data_dirs()' doesn't match anything in file 'src/preferences.vala'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

xfce.xfce4-netload-plugin:

warning: attribute-typo
A likely typo in `rev-prefix` argument was found, did you mean `prefix`?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-notes-plugin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-notes-plugin/default.nix:45:5:
```
   |
45 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4notifyd:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4panel:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'gettext' doesn't match anything in file './libxfce4panel/abicheck.sh'
substituteStream(): WARNING: pattern 'gettext' doesn't match anything in file './autogen.sh'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/core/xfce4-panel/default.nix:45:15:
```
   |
45 |   patches = [ ./xfce4-panel-datadir.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'gettext' doesn't match anything in file './libxfce4panel/abicheck.sh'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'gettext' doesn't match anything in file './autogen.sh'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

xfce.xfce4-power-manager:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-pulseaudio-plugin:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-screenshooter:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-sensors-plugin:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix:50:5:
```
   |
50 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

xfce.xfce4session:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `xorg`.
Near pkgs/desktops/xfce/core/xfce4-session/default.nix:1:99:
```
  |
1 | { mkXfceDerivation, polkit, exo, libxfce4util, libxfce4ui, xfconf, iceauth, gtk3, glib, libwnck3, xorg, xfce4-session }:
  |                                                                                                   ^
```
xfce.xfce4settings:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/xsettings.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/workspaces.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/keyboards.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/keyboard-shortcuts.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/keyboard-layout.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/gtk-decorations.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/displays.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/displays-upower.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/debug.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/clipboard-manager.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/accessibility.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-manager/xfce-settings-manager-dialog.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-manager/main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-editor/xfce-settings-prop-dialog.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-editor/xfce-settings-editor-box.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-editor/xfce-settings-cell-renderer.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-editor/main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-window.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper-utils.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper-main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper-launcher-dialog.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper-chooser.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-chooser.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/keyboard-settings/xfce-keyboard-settings.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/keyboard-settings/main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/keyboard-settings/command-dialog.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/display-settings/scrollarea.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/display-settings/main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/display-settings/foo-marshal.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/color-settings/main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/color-settings/color-profile.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/color-settings/color-device.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/appearance-settings/main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/accessibility-settings/main.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/accessibility-settings/find-cursor.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './common/xfce-randr.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './common/edid-parse.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './common/display-profiles.c'
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './common/display-name.c'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `automakeAddFlags`.
Near pkgs/desktops/xfce/core/xfce4-settings/default.nix:1:21:
```
  |
1 | { mkXfceDerivation, automakeAddFlags, exo, garcon, gtk3, glib
  |                     ^
```
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/xsettings.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/workspaces.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/keyboards.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/keyboard-shortcuts.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/keyboard-layout.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/gtk-decorations.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/displays.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/displays-upower.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/debug.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/clipboard-manager.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfsettingsd/accessibility.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-manager/xfce-settings-manager-dialog.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-manager/main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-editor/xfce-settings-prop-dialog.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-editor/xfce-settings-editor-box.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-editor/xfce-settings-cell-renderer.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './xfce4-settings-editor/main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-window.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper-utils.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper-main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper-launcher-dialog.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-helper-chooser.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/xfce-mime-chooser.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/mime-settings/main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/keyboard-settings/xfce-keyboard-settings.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/keyboard-settings/main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/keyboard-settings/command-dialog.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/display-settings/scrollarea.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/display-settings/main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/display-settings/foo-marshal.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/color-settings/main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/color-settings/color-profile.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/color-settings/color-device.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/appearance-settings/main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/accessibility-settings/main.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './dialogs/accessibility-settings/find-cursor.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './common/xfce-randr.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './common/edid-parse.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './common/display-profiles.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"libinput-properties.h"' doesn't match anything in file './common/display-name.c'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

xfce.xfce4-systemload-plugin:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-systemload-plugin/default.nix:47:5:
```
   |
47 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4taskmanager:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `lib`.
Near pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix:1:3:
```
  |
1 | { lib, mkXfceDerivation, exo, gtk3, libwnck3, libXmu }:
  |   ^
```
xfce.xfce4-timer-plugin:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin/default.nix:41:5:
```
   |
41 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-timer-plugin/default.nix:42:5:
```
   |
42 |     maintainers = [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-verve-plugin:

warning: attribute-typo
A likely typo in `rev-prefix` argument was found, did you mean `prefix`?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `xfconf`.
Near pkgs/desktops/xfce/panel-plugins/xfce4-verve-plugin/default.nix:8:3:
```
  |
8 | , xfconf
  |   ^
```
xfce.xfce4-whiskermenu-plugin:

warning: attribute-typo
A likely typo in `rev-prefix` argument was found, did you mean `prefix`?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: unnecessary-parallel-building
Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfce4-xkb-plugin:

warning: attribute-typo
A likely typo in `rev-prefix` argument was found, did you mean `prefix`?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfconf:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfdashboard:

warning: attribute-typo
A likely typo in `rev-prefix` argument was found, did you mean `prefix`?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfdesktop:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xfce.xfwm4:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

xmonad_log_applet_xfce:

warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/window-managers/xmonad/log-applet/default.nix:32:15:
```
   |
32 |   patches = [ ./fix-paths.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
