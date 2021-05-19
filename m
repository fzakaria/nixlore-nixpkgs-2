From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: 1.7.0 -> 1.7.1
Date: Wed, 19 May 2021 05:07:18 +0000
Message-ID: <123622.c843749615@nixpkgs.nixlore.dev>
In-Reply-To: <123622@nixpkgs.nixlore.dev>
References: <123622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123622#issuecomment-843749615
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123622` at fa8d1b33 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  868 packages marked as broken and skipped:

- OVMF-CSM
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- agdaPackages.iowa-stdlib
- aldor
- alliance
- ams-lv2
- amuleDaemon
- ...

  14971 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OVMF
- OVMF-secureBoot
- ...

  54 packages built successfully:

- asciidoctor
- at-spi2-atk
- at-spi2-core
- atk (gnome.atk ,gnome2.atk)
- avahi
- cairo (gnome2.cairo)
- cups
- dbus
- dconf (gnome.dconf ,xfce.dconf)
- epoxy
- gdk-pixbuf
- gobject-introspection (gnome.gobject-introspection)
- libgudev (gnome.libgudev)
- libsoup (gnome.libsoup)
- tracker (gnome.tracker)
- pango (gnome2.pango)
- harfbuzz
- json-glib
- lasem
- libglvnd
- libinput
- libqrtr-glib
- libva
- libvdpau
- libwacom
- libxkbcommon (libxkbcommon_8)
- maiko
- python38Packages.pycairo
- python38Packages.pygobject3
- runningx
- xkeyboard_config (xorg.xkeyboardconfig)
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libX11
- xorg.libXScrnSaver
- xorg.libXcomposite
- xorg.libXcursor
- xorg.libXdamage
- xorg.libXext
- xorg.libXfixes
- xorg.libXft
- xorg.libXi
- xorg.libXinerama
- xorg.libXmu
- xorg.libXpm
- xorg.libXrandr
- xorg.libXrender
- xorg.libXres
- xorg.libXt
- xorg.libXtst
- xorg.libXv
- xorg.libXvMC
- xorg.libXxf86vm
- xorg.xauth
- yabasic

--------

Result of `nixpkgs-review pr 123622` at fa8d1b33 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  780 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- agdaPackages.iowa-stdlib
- ...

  5 packages failed to build:

- linuxPackages_5_4.amdgpu-pro <https://gist.github.com/8c3097967cf6d7b60923eac7e8e8cc17>
- linuxPackages_hardened.amdgpu-pro <https://gist.github.com/49ef584ce28d92f258d9c8813572f7c7>
- linuxPackages_xanmod.amdgpu-pro <https://gist.github.com/5f8922487009171b51433b113009dfa1>
- oraclejdk11 <https://gist.github.com/a4b61f7a897eca1eeaff2c68e8463d4b>
- oraclejdk14 <https://gist.github.com/38143a9ca422df4530a5f07a3b498ded>

  16550 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- ...

  62 packages built successfully:

- asciidoctor
- at-spi2-atk
- at-spi2-core
- atk (gnome.atk ,gnome2.atk)
- avahi
- cairo (gnome2.cairo)
- cinelerra
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dwmblocks
- epoxy
- gdk-pixbuf
- gobject-introspection (gnome.gobject-introspection)
- gsettings-desktop-schemas (gnome.gsettings-desktop-schemas)
- libgudev (gnome.libgudev)
- libsoup (gnome.libsoup)
- tracker (gnome.tracker)
- pango (gnome2.pango)
- harfbuzz
- json-glib
- lasem
- libGL
- libass
- libglvnd
- libinput
- libnotify
- libqrtr-glib
- libva
- libvdpau
- libwacom
- libxkbcommon (libxkbcommon_8)
- perl532Packages.X11Protocol
- python38Packages.pycairo
- python38Packages.pygobject3
- wrapGAppsNoGuiHook
- xkbmon
- xkeyboard_config (xorg.xkeyboardconfig)
- xlibsWrapper (xorg.xlibsWrapper)
- xorg.libX11
- xorg.libXScrnSaver
- xorg.libXcomposite
- xorg.libXcursor
- xorg.libXdamage
- xorg.libXext
- xorg.libXfixes
- xorg.libXft
- xorg.libXi
- xorg.libXinerama
- xorg.libXmu
- xorg.libXpm
- xorg.libXrandr
- xorg.libXrender
- xorg.libXres
- xorg.libXt
- xorg.libXtst
- xorg.libXv
- xorg.libXvMC
- xorg.libXxf86vm
- xorg.xauth
- yabasic

  138 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1547:5:
```
     |
1547 |     meta.platforms = lib.platforms.unix;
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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:741:5:
```
    |
741 |     meta.platforms = lib.platforms.unix;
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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2210:5:
```
     |
2210 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2431:5:
```
     |
2431 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2418:5:
```
     |
2418 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2613:5:
```
     |
2613 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2197:5:
```
     |
2197 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2652:5:
```
     |
2652 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2912:5:
```
     |
2912 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2821:5:
```
     |
2821 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2899:5:
```
     |
2899 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1677:5:
```
     |
1677 |     meta.platforms = lib.platforms.unix;
     |     ^
```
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

Near pkgs/servers/x11/xorg/default.nix:2626:5:
```
     |
2626 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2054:5:
```
     |
2054 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1365:5:
```
     |
1365 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2548:5:
```
     |
2548 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2639:5:
```
     |
2639 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2522:5:
```
     |
2522 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2652:5:
```
     |
2652 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2808:5:
```
     |
2808 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2522:5:
```
     |
2522 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1560:5:
```
     |
1560 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1625:5:
```
     |
1625 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2418:5:
```
     |
2418 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:702:5:
```
    |
702 |     meta.platforms = lib.platforms.unix;
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:780:5:
```
    |
780 |     meta.platforms = lib.platforms.unix;
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1547:5:
```
     |
1547 |     meta.platforms = lib.platforms.unix;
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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2808:5:
```
     |
2808 |     meta.platforms = lib.platforms.unix;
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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1313:5:
```
     |
1313 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2795:5:
```
     |
2795 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1872:5:
```
     |
1872 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2730:5:
```
     |
2730 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1859:5:
```
     |
1859 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1573:5:
```
     |
1573 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2639:5:
```
     |
2639 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2041:5:
```
     |
2041 |     meta.platforms = lib.platforms.unix;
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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1781:5:
```
     |
1781 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2431:5:
```
     |
2431 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2899:5:
```
     |
2899 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1677:5:
```
     |
1677 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1209:5:
```
     |
1209 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1664:5:
```
     |
1664 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2834:5:
```
     |
2834 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2444:5:
```
     |
2444 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1937:5:
```
     |
1937 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2821:5:
```
     |
2821 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:624:5:
```
    |
624 |     meta.platforms = lib.platforms.unix;
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:741:5:
```
    |
741 |     meta.platforms = lib.platforms.unix;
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:702:5:
```
    |
702 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2626:5:
```
     |
2626 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2782:5:
```
     |
2782 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1560:5:
```
     |
1560 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2743:5:
```
     |
2743 |     meta.platforms = lib.platforms.unix;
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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2379:5:
```
     |
2379 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:624:5:
```
    |
624 |     meta.platforms = lib.platforms.unix;
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1664:5:
```
     |
1664 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2860:5:
```
     |
2860 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2860:5:
```
     |
2860 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1599:5:
```
     |
1599 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1586:5:
```
     |
1586 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1274:5:
```
     |
1274 |     meta.platforms = lib.platforms.unix;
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2795:5:
```
     |
2795 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2366:5:
```
     |
2366 |     meta.platforms = lib.platforms.unix;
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1599:5:
```
     |
1599 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2782:5:
```
     |
2782 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2496:5:
```
     |
2496 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2509:5:
```
     |
2509 |     meta.platforms = lib.platforms.unix;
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2509:5:
```
     |
2509 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2613:5:
```
     |
2613 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:18:5:
```
   |
18 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1963:5:
```
     |
1963 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2730:5:
```
     |
2730 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2912:5:
```
     |
2912 |     meta.platforms = lib.platforms.unix;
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2470:5:
```
     |
2470 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1365:5:
```
     |
1365 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2366:5:
```
     |
2366 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2470:5:
```
     |
2470 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2054:5:
```
     |
2054 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1313:5:
```
     |
1313 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:1274:5:
```
     |
1274 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2496:5:
```
     |
2496 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:18:5:
```
   |
18 |     meta.platforms = lib.platforms.unix;
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1209:5:
```
     |
1209 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2379:5:
```
     |
2379 |     meta.platforms = lib.platforms.unix;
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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1625:5:
```
     |
1625 |     meta.platforms = lib.platforms.unix;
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1326:5:
```
     |
1326 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2548:5:
```
     |
2548 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2743:5:
```
     |
2743 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1573:5:
```
     |
1573 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1040:5:
```
     |
1040 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1586:5:
```
     |
1586 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2834:5:
```
     |
2834 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:780:5:
```
    |
780 |     meta.platforms = lib.platforms.unix;
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1326:5:
```
     |
1326 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1040:5:
```
     |
1040 |     meta.platforms = lib.platforms.unix;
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
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2444:5:
```
     |
2444 |     meta.platforms = lib.platforms.unix;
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
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
