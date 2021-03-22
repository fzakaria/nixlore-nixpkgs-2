From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: Read system configuration files from /etc directory
Date: Mon, 22 Mar 2021 05:04:04 +0000
Message-ID: <117168.c803762205@nixpkgs.nixlore.dev>
In-Reply-To: <117168@nixpkgs.nixlore.dev>
References: <117168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117168#issuecomment-803762205
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117168` at 9a7a2257 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libsForQt512.kdeplasma-addons
- libsForQt512.ksysguard
- libsForQt512.plasma-desktop
- libsForQt514.kdeplasma-addons
- libsForQt514.ksysguard
- libsForQt514.plasma-desktop

  18 packages built successfully:

- collectd
- collectd-data
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.ksysguard (libsForQt515.ksysguard ,plasma5Packages.ksysguard)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)
- lm_sensors
- lxqt.lxqt-panel
- mate.mate-sensors-applet
- monitoring-plugins
- netdata
- psensor
- python38Packages.py3status
- python38Packages.pysensors
- python39Packages.py3status
- python39Packages.pysensors
- xfce.xfce4-hardware-monitor-plugin (xfce.xfce4_hardware_monitor_plugin)
- xfce.xfce4-sensors-plugin (xfce.xfce4_sensors_plugin)
- xsensors

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/lm-sensors/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 117168` at 9a7a2257 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libsForQt512.kdeplasma-addons
- libsForQt512.ksysguard
- libsForQt512.plasma-desktop
- libsForQt514.kdeplasma-addons
- libsForQt514.ksysguard
- libsForQt514.plasma-desktop

  19 packages built successfully:

- check-wmiplus
- collectd
- collectd-data
- libsForQt5.kdeplasma-addons (libsForQt515.kdeplasma-addons ,plasma5Packages.kdeplasma-addons)
- libsForQt5.ksysguard (libsForQt515.ksysguard ,plasma5Packages.ksysguard)
- libsForQt5.plasma-desktop (libsForQt515.plasma-desktop ,plasma5Packages.plasma-desktop)
- lm_sensors
- lxqt.lxqt-panel
- mate.mate-sensors-applet
- monitoring-plugins
- netdata
- psensor
- python38Packages.py3status
- python38Packages.pysensors
- python39Packages.py3status
- python39Packages.pysensors
- xfce.xfce4-hardware-monitor-plugin (xfce.xfce4_hardware_monitor_plugin)
- xfce.xfce4-sensors-plugin (xfce.xfce4_sensors_plugin)
- xsensors

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/lm-sensors/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
