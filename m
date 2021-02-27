From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/52] xfce: update to version 4.16
Date: Sat, 27 Feb 2021 16:21:27 +0000
Message-ID: <114567.c787097416@nixpkgs.nixlore.dev>
In-Reply-To: <114567@nixpkgs.nixlore.dev>
References: <114567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114567#issuecomment-787097416
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114567` at 0eb3a2e2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- xfce.xfce4-embed-plugin
- xfce.xfce4-hardware-monitor-plugin
- xfce.xfce4_embed_plugin
- xfce.xfce4_hardware_monitor_plugin

  4 packages failed to build:

- lightdm_gtk_greeter <https://gist.github.com/c61800198fbeb24c8c0f888f0da8e3f1>
- xfce.xfce4-datetime-plugin <https://gist.github.com/f07db9e80df34721ed738557c654ea4c> (xfce.xfce4_datetime_plugin)
- xfce.xfce4-dockbarx-plugin <https://gist.github.com/59cb3144c3017ff902a4c599ecc029aa> (xfce.xfce4_dockbarx_plugin)
- xmonad_log_applet_xfce <https://gist.github.com/da85c338bf2a479b84e8cba869e8d4b9>

  54 packages built:

- pragha <https://gist.github.com/bbd9f098e7842f2feee6dde68d53eef7>
- xfce.exo <https://gist.github.com/eb42787532edf17f78d5cc883bfb60bd>
- xfce.garcon <https://gist.github.com/0e84df428f0736a518d492065cd2bf86>
- xfce.gigolo <https://gist.github.com/7ecb0e24714747a114f220cfa75bb947>
- xfce.libxfce4ui <https://gist.github.com/b4c7f3bfefde5798128cf115fb5d972a> (xfce.libxfce4ui_gtk3)
- xfce.libxfce4util <https://gist.github.com/fd38490178403f6dab96482c1fef0ed7>
- xfce.mousepad <https://gist.github.com/a253b9375c94553065cbab43564da63a>
- xfce.orage <https://gist.github.com/34ae07e477ba2ae183279a2141b1d9bd>
- xfce.parole <https://gist.github.com/fdb1afc09c4f3af711a79c0f8864e337>
- xfce.ristretto <https://gist.github.com/d95d639c4241481341dfd1f7362aedd2>
- xfce.terminal <https://gist.github.com/6fa06aa7dab97ef116f2a5af9620e522> (xfce.xfce4-terminal ,xfce.xfce4terminal)
- xfce.thunar <https://gist.github.com/5f020efc5e375e6cc259422206b7e880> (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin <https://gist.github.com/46d6e6a871b72140343e2502847a00a4>
- xfce.thunar-dropbox-plugin <https://gist.github.com/50a6c41e305e5945dfe216d1432cee88>
- xfce.thunar-volman <https://gist.github.com/61df76136837fd7c9a570102251db827> (xfce.thunar_volman)
- xfce.tumbler <https://gist.github.com/e3d6ec6ee75dff4dc462d3468aac88f0>
- xfce.xfburn <https://gist.github.com/5e6745d574c36a0e4abdd18f6b088cec>
- xfce.xfce4-appfinder <https://gist.github.com/c20095a35e3aa86089b6fbdd653222c1> (xfce.xfce4_appfinder)
- xfce.xfce4-battery-plugin <https://gist.github.com/4d7c462075b5d2a9507863cf10a9bf54> (xfce.xfce4_battery_plugin)
- xfce.xfce4-clipman-plugin <https://gist.github.com/03ddd9d373589c18ebb7e68d467e47e9> (xfce.xfce4_clipman_plugin)
- xfce.xfce4-cpufreq-plugin <https://gist.github.com/2b8f3b7418b94b51dbb0cf3af303b181> (xfce.xfce4_cpufreq_plugin)
- xfce.xfce4-cpugraph-plugin <https://gist.github.com/ac11f10968bbb562cf2c0abdcc62807a> (xfce.xfce4_cpugraph_plugin)
- xfce.xfce4-dev-tools <https://gist.github.com/5039e01772d3328e345413e06a5a98c6> (xfce.xfce4_dev_tools)
- xfce.xfce4-dict <https://gist.github.com/4245339c9976dfcf95cb4d094b44b374>
- xfce.xfce4-eyes-plugin <https://gist.github.com/1220f0b52200dda78a9f79be77df0991> (xfce.xfce4_eyes_plugin)
- xfce.xfce4-fsguard-plugin <https://gist.github.com/986df2830112bee9adfb3745443b8a13> (xfce.xfce4_fsguard_plugin)
- xfce.xfce4-genmon-plugin <https://gist.github.com/6ff563d38e5000ceb0716a7f1f2d3af4> (xfce.xfce4_genmon_plugin)
- xfce.xfce4-i3-workspaces-plugin <https://gist.github.com/d1092e72583ef8a237dd04651cdd0020>
- xfce.xfce4-mailwatch-plugin <https://gist.github.com/5f9d9b1827813ac9e2ecd609e3e58fb5> (xfce.xfce4_mailwatch_plugin)
- xfce.xfce4-mpc-plugin <https://gist.github.com/5896f6e84346c0173e97cbda59efcdb5> (xfce.xfce4_mpc_plugin)
- xfce.xfce4-namebar-plugin <https://gist.github.com/78b231d633c362fb8c2f3bcbf5fcf892> (xfce.xfce4_namebar_plugin)
- xfce.xfce4-netload-plugin <https://gist.github.com/d9e67724eb359f7ffcc59d3e0a8f1a45> (xfce.xfce4_netload_plugin)
- xfce.xfce4-notes-plugin <https://gist.github.com/c9818674c5e0fd1c13b6306ea42ffdc6> (xfce.xfce4_notes_plugin)
- xfce.xfce4notifyd <https://gist.github.com/ee80db1dc9f1bd542466cc52e42a7d0c> (xfce.xfce4-notifyd)
- xfce.xfce4panel <https://gist.github.com/0bdb96eb528bf9b057a39b395fc1b87f> (xfce.xfce4-panel ,xfce.xfce4panel_gtk3)
- xfce.xfce4-power-manager <https://gist.github.com/3ad3428e3c87a2f9deac19de47dd9694> (xfce.xfce4_power_manager ,xfce.xfce4_power_manager_gtk3)
- xfce.xfce4-pulseaudio-plugin <https://gist.github.com/8231967e1f8e8abae1bc36fe6bb15f2f> (xfce.xfce4_pulseaudio_plugin)
- xfce.xfce4-screenshooter <https://gist.github.com/464039e8e1004849c5bacfcbd18c9a97>
- xfce.xfce4-sensors-plugin <https://gist.github.com/a7b4bb162cd3c28e0b5890c7a2f88b6e> (xfce.xfce4_sensors_plugin)
- xfce.xfce4session <https://gist.github.com/048c62dcd6344caf9157f2094aff04c0> (xfce.xfce4-session)
- xfce.xfce4settings <https://gist.github.com/bdcf9e335af11fead15591a7666d3615> (xfce.xfce4-settings)
- xfce.xfce4-systemload-plugin <https://gist.github.com/dfa3588ae386b429bc9921151ed19c4a> (xfce.xfce4_systemload_plugin)
- xfce.xfce4taskmanager <https://gist.github.com/22e9f4ff8b1bbbce06bd4ac004f77638> (xfce.xfce4-taskmanager)
- xfce.xfce4-timer-plugin <https://gist.github.com/ea7c10fc64bee35f8c4d010e50b5312f> (xfce.xfce4_timer_plugin)
- xfce.xfce4-verve-plugin <https://gist.github.com/d41182f1be17703eda2dca1aab556d15> (xfce.xfce4_verve_plugin)
- xfce.xfce4volumed_pulse <https://gist.github.com/bbaafcbefce547ebd488bba966905f4c> (xfce.xfce4-volumed-pulse)
- xfce.xfce4-weather-plugin <https://gist.github.com/63055ab64e6ee855b13c2b77c373b11b> (xfce.xfce4_weather_plugin)
- xfce.xfce4-whiskermenu-plugin <https://gist.github.com/eab132fac5778688691e760d281680b0> (xfce.xfce4_whiskermenu_plugin)
- xfce.xfce4-windowck-plugin <https://gist.github.com/94a48a3898eae01e20663f2e718d6862> (xfce.xfce4_windowck_plugin)
- xfce.xfce4-xkb-plugin <https://gist.github.com/3156b0dbfcd024fed94d8c5b95b71f8a> (xfce.xfce4_xkb_plugin)
- xfce.xfconf <https://gist.github.com/ccf802d931347653441c73c0857e253a>
- xfce.xfdashboard <https://gist.github.com/9bab830a447d23180fdaa6ab94aa6ac0>
- xfce.xfdesktop <https://gist.github.com/3fdf4273d6594f5e4c46b330509e2017>
- xfce.xfwm4 <https://gist.github.com/2f3777984938747babd3fd74e5a263cd>

  13 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-cpugraph-plugin/default.nix:59:5:
```
   |
59 |     maintainers = [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix:41:5:
```
   |
41 |     maintainers = [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-notes-plugin/default.nix:45:5:
```
   |
45 |     maintainers = [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/applications/xfce4-dict/default.nix:10:15:
```
   |
10 |   patches = [ ./configure-gio.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/core/thunar/default.nix:48:5:
```
   |
48 |     ./thunarx_plugins_directory.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/core/xfce4-panel/default.nix:45:15:
```
   |
45 |   patches = [ ./xfce4-panel-datadir.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix:50:5:
```
   |
50 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `automakeAddFlags`.
Near pkgs/desktops/xfce/applications/ristretto/default.nix:1:21:
```
  |
1 | { mkXfceDerivation, automakeAddFlags, gtk3, glib, libexif
  |                     ^
```
- warning: unused-argument

Unused argument: `automakeAddFlags`.
Near pkgs/desktops/xfce/core/xfce4-settings/default.nix:1:21:
```
  |
1 | { mkXfceDerivation, automakeAddFlags, exo, garcon, gtk3, glib
  |                     ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix:1:3:
```
  |
1 | { lib, mkXfceDerivation, exo, gtk3, libwnck3, libXmu }:
  |   ^
```
- warning: unused-argument

Unused argument: `libjpeg`.
Near pkgs/desktops/xfce/core/tumbler/default.nix:8:3:
```
  |
8 | , libjpeg
  |   ^
```
- warning: unused-argument

Unused argument: `xorg`.
Near pkgs/desktops/xfce/core/xfce4-session/default.nix:1:99:
```
  |
1 | { mkXfceDerivation, polkit, exo, libxfce4util, libxfce4ui, xfconf, iceauth, gtk3, glib, libwnck3, xorg, xfce4-session }:
  |                                                                                                   ^
```
--------

Result of `nixpkgs-review pr 114567` at 0eb3a2e2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- xfce.xfce4-embed-plugin
- xfce.xfce4-hardware-monitor-plugin
- xfce.xfce4-vala-panel-appmenu-plugin
- xfce.xfce4_embed_plugin
- xfce.xfce4_hardware_monitor_plugin

  4 packages failed to build:

- lightdm_gtk_greeter <https://gist.github.com/0e785cac30a8e23125968dd6e019f6e5>
- xfce.xfce4-datetime-plugin <https://gist.github.com/75d84f4df64c26e8b49574ae80f0b338> (xfce.xfce4_datetime_plugin)
- xfce.xfce4-dockbarx-plugin <https://gist.github.com/ec359448435e8df9f9af3c34d3988095> (xfce.xfce4_dockbarx_plugin)
- xmonad_log_applet_xfce <https://gist.github.com/61c56c757e6774cd7712f33953f27159>

  54 packages built:

- pragha <https://gist.github.com/7cf171e15319883ecb2474fc1c7a91eb>
- xfce.exo <https://gist.github.com/bea461a65ae2b4469b1e0b772316071e>
- xfce.garcon <https://gist.github.com/325477ce09257799201fd42cc4fa807e>
- xfce.gigolo <https://gist.github.com/ef7f65f156fb4a3d2544e1e0ffbdd821>
- xfce.libxfce4ui <https://gist.github.com/d160fc1a3856090638892dbac264d978> (xfce.libxfce4ui_gtk3)
- xfce.libxfce4util <https://gist.github.com/4762301b0528d0dba6e59d529aa87603>
- xfce.mousepad <https://gist.github.com/0b219376a5e05849a2aeb044f4dc1185>
- xfce.orage <https://gist.github.com/ec113f6630c93d66c72867f88f7d19f4>
- xfce.parole <https://gist.github.com/b05f1003f084e94a238216d92cfb8683>
- xfce.ristretto <https://gist.github.com/65d531f3e0e9da398411eba67840fa31>
- xfce.terminal <https://gist.github.com/51e46e99453f3e4ec4312d2058d5a83a> (xfce.xfce4-terminal ,xfce.xfce4terminal)
- xfce.thunar <https://gist.github.com/da669e5b71993c91774b7be3642123a2> (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin <https://gist.github.com/619b3cfabcf64ce6c89685f068481c87>
- xfce.thunar-dropbox-plugin <https://gist.github.com/3005535962b97cb44d0058d4bfbe8131>
- xfce.thunar-volman <https://gist.github.com/b368970c06e225d5a441a9825b9f8eaa> (xfce.thunar_volman)
- xfce.tumbler <https://gist.github.com/618031acd059e3289a8e9e2a21b6fdde>
- xfce.xfburn <https://gist.github.com/e141a2f0811a2027bb668750466daf9b>
- xfce.xfce4-appfinder <https://gist.github.com/f4c6be1fe7ae0d6a7b6bbbcfc37d0188> (xfce.xfce4_appfinder)
- xfce.xfce4-battery-plugin <https://gist.github.com/16de828cd7181a2b3a4d649867bca46b> (xfce.xfce4_battery_plugin)
- xfce.xfce4-clipman-plugin <https://gist.github.com/ba065e80bcd9d9f32f3bbedc71e38844> (xfce.xfce4_clipman_plugin)
- xfce.xfce4-cpufreq-plugin <https://gist.github.com/5cb44823d74bef378cf939e4dd455444> (xfce.xfce4_cpufreq_plugin)
- xfce.xfce4-cpugraph-plugin <https://gist.github.com/748e1cef9af51748f14de1f2d5252b65> (xfce.xfce4_cpugraph_plugin)
- xfce.xfce4-dev-tools <https://gist.github.com/4eef256ef3e86b207f4659767589b087> (xfce.xfce4_dev_tools)
- xfce.xfce4-dict <https://gist.github.com/d64e9eb626b0058c4df292328116860c>
- xfce.xfce4-eyes-plugin <https://gist.github.com/24e4cf4ff6306a72e9252003578431c6> (xfce.xfce4_eyes_plugin)
- xfce.xfce4-fsguard-plugin <https://gist.github.com/c6e262f88fe078a43995d016001a0f60> (xfce.xfce4_fsguard_plugin)
- xfce.xfce4-genmon-plugin <https://gist.github.com/16c9feccc517214369602be34aee7871> (xfce.xfce4_genmon_plugin)
- xfce.xfce4-i3-workspaces-plugin <https://gist.github.com/bdc5e6f542b0180be809f5b7554299a2>
- xfce.xfce4-mailwatch-plugin <https://gist.github.com/40850f1d2f833ac6916977205c88e8ab> (xfce.xfce4_mailwatch_plugin)
- xfce.xfce4-mpc-plugin <https://gist.github.com/93683da2839660dbbfac4fd33756d2ab> (xfce.xfce4_mpc_plugin)
- xfce.xfce4-namebar-plugin <https://gist.github.com/0955af7fd919608fad019742a87d4ea5> (xfce.xfce4_namebar_plugin)
- xfce.xfce4-netload-plugin <https://gist.github.com/eb366d4e010813f2d24de766dcdfb903> (xfce.xfce4_netload_plugin)
- xfce.xfce4-notes-plugin <https://gist.github.com/9ac764993bc7c59944b3b2bc654477db> (xfce.xfce4_notes_plugin)
- xfce.xfce4notifyd <https://gist.github.com/a75b24ed33c5c29680a75e3d5c8ebf65> (xfce.xfce4-notifyd)
- xfce.xfce4panel <https://gist.github.com/8d0c924ffcf4f5e74624f8d21047483a> (xfce.xfce4-panel ,xfce.xfce4panel_gtk3)
- xfce.xfce4-power-manager <https://gist.github.com/c8bcf99709f73ae41716262a028558b0> (xfce.xfce4_power_manager ,xfce.xfce4_power_manager_gtk3)
- xfce.xfce4-pulseaudio-plugin <https://gist.github.com/531add185384e21a4044845913849ebb> (xfce.xfce4_pulseaudio_plugin)
- xfce.xfce4-screenshooter <https://gist.github.com/b67907900d430d460d3c91cc7509ca94>
- xfce.xfce4-sensors-plugin <https://gist.github.com/5ea5581d435d746f1e55b8e33ab964cf> (xfce.xfce4_sensors_plugin)
- xfce.xfce4session <https://gist.github.com/d8f2ead066bc3388886bed2d4c9e0d3c> (xfce.xfce4-session)
- xfce.xfce4settings <https://gist.github.com/4c41bffdfbb6c0512bd6a2af94f16c1d> (xfce.xfce4-settings)
- xfce.xfce4-systemload-plugin <https://gist.github.com/f077a47ec8924cd6a63b6c239fc4d30b> (xfce.xfce4_systemload_plugin)
- xfce.xfce4taskmanager <https://gist.github.com/118b988e9cf9c066da7eb1ab0984aa4d> (xfce.xfce4-taskmanager)
- xfce.xfce4-timer-plugin <https://gist.github.com/e0f07f301205bab633198e9baf0ccf1d> (xfce.xfce4_timer_plugin)
- xfce.xfce4-verve-plugin <https://gist.github.com/08220efc255fc7c608cfc3f724dd8968> (xfce.xfce4_verve_plugin)
- xfce.xfce4volumed_pulse <https://gist.github.com/3e1f735a389001fa199194c4560cdcd8> (xfce.xfce4-volumed-pulse)
- xfce.xfce4-weather-plugin <https://gist.github.com/fc3a372f27d04730066a7dda6d8a519b> (xfce.xfce4_weather_plugin)
- xfce.xfce4-whiskermenu-plugin <https://gist.github.com/c74a85a764bc1bfb3e79c2cba37c1c10> (xfce.xfce4_whiskermenu_plugin)
- xfce.xfce4-windowck-plugin <https://gist.github.com/f70fa8eeef06fcb245b749234cab2149> (xfce.xfce4_windowck_plugin)
- xfce.xfce4-xkb-plugin <https://gist.github.com/6d494646b160a4de056196e65154bcd3> (xfce.xfce4_xkb_plugin)
- xfce.xfconf <https://gist.github.com/89ff12ca31cdb602ec0df2a53587c580>
- xfce.xfdashboard <https://gist.github.com/fe042e8b2d856b75e3b818133c165c3a>
- xfce.xfdesktop <https://gist.github.com/5d822be2bc717a2964655b4ba110b434>
- xfce.xfwm4 <https://gist.github.com/df12d88bae3b41557c92a39628e07602>

  13 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-cpugraph-plugin/default.nix:59:5:
```
   |
59 |     maintainers = [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix:41:5:
```
   |
41 |     maintainers = [ ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/xfce/panel-plugins/xfce4-notes-plugin/default.nix:45:5:
```
   |
45 |     maintainers = [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/applications/xfce4-dict/default.nix:10:15:
```
   |
10 |   patches = [ ./configure-gio.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/core/thunar/default.nix:48:5:
```
   |
48 |     ./thunarx_plugins_directory.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/core/xfce4-panel/default.nix:45:15:
```
   |
45 |   patches = [ ./xfce4-panel-datadir.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/xfce/panel-plugins/xfce4-mailwatch-plugin/default.nix:39:5:
```
   |
39 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/xfce/panel-plugins/xfce4-sensors-plugin/default.nix:50:5:
```
   |
50 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `automakeAddFlags`.
Near pkgs/desktops/xfce/applications/ristretto/default.nix:1:21:
```
  |
1 | { mkXfceDerivation, automakeAddFlags, gtk3, glib, libexif
  |                     ^
```
- warning: unused-argument

Unused argument: `automakeAddFlags`.
Near pkgs/desktops/xfce/core/xfce4-settings/default.nix:1:21:
```
  |
1 | { mkXfceDerivation, automakeAddFlags, exo, garcon, gtk3, glib
  |                     ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/desktops/xfce/applications/xfce4-taskmanager/default.nix:1:3:
```
  |
1 | { lib, mkXfceDerivation, exo, gtk3, libwnck3, libXmu }:
  |   ^
```
- warning: unused-argument

Unused argument: `libjpeg`.
Near pkgs/desktops/xfce/core/tumbler/default.nix:8:3:
```
  |
8 | , libjpeg
  |   ^
```
- warning: unused-argument

Unused argument: `xorg`.
Near pkgs/desktops/xfce/core/xfce4-session/default.nix:1:99:
```
  |
1 | { mkXfceDerivation, polkit, exo, libxfce4util, libxfce4ui, xfconf, iceauth, gtk3, glib, libwnck3, xorg, xfce4-session }:
  |                                                                                                   ^
```
