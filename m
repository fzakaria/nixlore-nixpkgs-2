From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeyboard_config: 2.31 -> 2.33
Date: Wed, 09 Jun 2021 15:07:39 +0000
Message-ID: <126367.c857781108@nixpkgs.nixlore.dev>
In-Reply-To: <126367@nixpkgs.nixlore.dev>
References: <126367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126367#issuecomment-857781108
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126367` at b1370dea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  62 packages marked as broken and skipped:

- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- airtame
- attract-mode
- blastem
- cassandra_2_1
- cassandra_2_2
- dvd-slideshow
- eagle7
- electron_3
- electron_4
- electron_5
- epsxe
- ffmpeg_3
- ffmpeg_3_4
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.osmosdr
- googleearth-pro
- grass
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_18_5
- hplip_3_18_5
- impressive
- invoice2data
- jboss
- keyfinder
- libgroove
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.virtualbox
- natron
- obinskit
- odpdown
- openrw
- opentsdb
- oven-media-engine
- pcsxr
- pdfdiff
- pig
- plover.stable
- ring-daemon
- spark
- termplay
- tvheadend
- twinkle
- unicap
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- xpdf
- yaxg

  4890 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- MIDIVisualizer
- OSCAR
- R
- SDL2_gfx
- SDL2_image
- SDL2_mixer
- SDL2_net
- SDL_gpu
- ...

  25 packages built successfully:

- SDL2
- SDL2_ttf
- adoptopenjdk-bin (adoptopenjdk-hotspot-bin-11 ,openjdk11-bootstrap)
- openjdk16-bootstrap (adoptopenjdk-hotspot-bin-15)
- openjdk8-bootstrap (adoptopenjdk-hotspot-bin-8)
- chromaprint
- ckbcomp
- ffmpeg (ffmpeg_4)
- gtk3 (gnome.gtk ,gtk3-x11)
- gssdp
- gupnp
- gupnp-igd
- libappindicator (libappindicator-gtk3)
- libdbusmenu-gtk3
- libindicator (libindicator-gtk3)
- libxkbcommon (libxkbcommon_8)
- libxklavier
- openconnect (openconnect_gnutls)
- qrencode
- smpeg2
- stoken
- xdotool
- xkbvalidate
- xkeyboard_config (xorg.xkeyboardconfig)
- xorg.xkbcomp

  52 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2106:5:
```
     |
2106 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1859:5:
```
     |
1859 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2171:5:
```
     |
2171 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1833:5:
```
     |
1833 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2262:5:
```
     |
2262 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1872:5:
```
     |
1872 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2106:5:
```
     |
2106 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1872:5:
```
     |
1872 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1859:5:
```
     |
1859 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2041:5:
```
     |
2041 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2054:5:
```
     |
2054 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2184:5:
```
     |
2184 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1937:5:
```
     |
1937 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2184:5:
```
     |
2184 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2171:5:
```
     |
2171 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1781:5:
```
     |
1781 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2041:5:
```
     |
2041 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2236:5:
```
     |
2236 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1807:5:
```
     |
1807 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1833:5:
```
     |
1833 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2015:5:
```
     |
2015 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2223:5:
```
     |
2223 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1716:5:
```
     |
1716 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1885:5:
```
     |
1885 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1807:5:
```
     |
1807 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2236:5:
```
     |
2236 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1937:5:
```
     |
1937 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1716:5:
```
     |
1716 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1963:5:
```
     |
1963 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2054:5:
```
     |
2054 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2210:5:
```
     |
2210 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2197:5:
```
     |
2197 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2119:5:
```
     |
2119 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2288:5:
```
     |
2288 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2301:5:
```
     |
2301 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2288:5:
```
     |
2288 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1885:5:
```
     |
1885 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1989:5:
```
     |
1989 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2210:5:
```
     |
2210 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2197:5:
```
     |
2197 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2223:5:
```
     |
2223 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1989:5:
```
     |
1989 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2002:5:
```
     |
2002 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2262:5:
```
     |
2262 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1898:5:
```
     |
1898 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2119:5:
```
     |
2119 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2015:5:
```
     |
2015 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1898:5:
```
     |
1898 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1963:5:
```
     |
1963 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2301:5:
```
     |
2301 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2002:5:
```
     |
2002 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1781:5:
```
     |
1781 |     meta.platforms = lib.platforms.unix;
     |     ^
```
