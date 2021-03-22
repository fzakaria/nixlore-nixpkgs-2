From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: Read system configuration files from /etc directory
Date: Mon, 22 Mar 2021 11:17:42 +0000
Message-ID: <117168.c803984184@nixpkgs.nixlore.dev>
In-Reply-To: <117168@nixpkgs.nixlore.dev>
References: <117168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117168#issuecomment-803984184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117168` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- libsForQt512.kdeplasma-addons
- libsForQt512.ksysguard
- libsForQt512.plasma-desktop
- libsForQt514.kdeplasma-addons
- libsForQt514.ksysguard
- libsForQt514.plasma-desktop

19 packages built:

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

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

check-wmiplus:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/monitoring/plugins/wmiplus/default.nix:74:5:
```
   |
74 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file 'check_wmi_plus_help.pl'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
