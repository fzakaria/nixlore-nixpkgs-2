From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: 1.20.11 -> 1.20.12
Date: Sat, 10 Jul 2021 08:17:03 +0000
Message-ID: <129812.c877594446@nixpkgs.nixlore.dev>
In-Reply-To: <129812@nixpkgs.nixlore.dev>
References: <129812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129812#issuecomment-877594446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129812` at a888c7fb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- easyeffects
- gtkd
- plover.stable
- tilix

  12 packages failed to build:

- flashfocus <https://gist.github.com/87ccef3ba1d487a9a556e0782b30e5b7>
- gtksourceview4 <https://gist.github.com/2e854b18a62701d14fba0aebf0b06521> (gnome.gtksourceview4)
- vimiv <https://gist.github.com/9276299275f52cd471863bfbfcfe33d9>
- xorg.xf86videoark <https://gist.github.com/a908dcb001f4e5efb5e3a451f6db7886>
- xorg.xf86videogeode <https://gist.github.com/1cdc2eac17c25de783ca301614def2ae>
- xorg.xf86videoglide <https://gist.github.com/95c8ed9ffbf2a94aeb24d2fdd1010c4d>
- xorg.xf86videonewport <https://gist.github.com/781dbf74525dedceb34548aef913e44f>
- xorg.xf86videos3virge <https://gist.github.com/bdf16b403839a92d78453166efbdf550>
- xorg.xf86videosavage <https://gist.github.com/17eb216f7ebddd5c8d198b3eec9e6773>
- xorg.xf86videotga <https://gist.github.com/43736781467c847cd27f3bb09fee8383>
- xorg.xf86videovoodoo <https://gist.github.com/73fc174dc09ba07a53f79920313f03ed>
- xorg.xf86videowsfb <https://gist.github.com/8f766d9fc2a160d88874b538c674aaa0>

  270 packages skipped due to time constraints:

- adapta-gtk-theme
- akira-unstable
- almanah
- apostrophe
- balsa
- banking
- baobab (gnome.baobab)
- caerbannog
- caffeine-ng
- calls
- ...

  122 packages built successfully:

- alttab
- amtk
- autokey
- autotiling
- bamf
- dockbarx
- flatpak
- flent
- frame
- gajim
- geis
- girara
- gjs (gnome.gjs)
- gnome.devhelp
- gnome.gdm
- gnome.gnome-clocks
- gnome.gnome-user-share
- gtksourceview (gnome.gtksourceview ,gtksourceview3 ,xfce.gtksourceview)
- libdazzle (gnome.libdazzle)
- gnome.mutter334 (pantheon.mutter)
- gnome.nautilus
- grail
- i3
- i3-balance-workspace
- i3-layout-manager
- i3-resurrect
- i3-wk-switch
- i3altlayout
- joystickwake
- libadwaita
- libhandy
- neap
- ostree
- pa_applet
- pantheon.elementary-dock
- pantheon.gala
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- paperwork
- perl530Packages.Gtk3ImageView
- perl532Packages.Gtk3ImageView
- perl532Packages.OpenGL
- powerline (python38Packages.powerline)
- python38Packages.dogtail
- python38Packages.ewmh
- python38Packages.i3ipc
- python38Packages.liblarch
- python38Packages.py3status
- python38Packages.pynput
- python38Packages.pystray
- ueberzug (python38Packages.ueberzug)
- python38Packages.xlib
- python38Packages.xvfbwrapper
- python39Packages.dogtail
- python39Packages.ewmh
- python39Packages.i3ipc
- python39Packages.liblarch
- python39Packages.powerline
- python39Packages.py3status
- python39Packages.pynput
- python39Packages.pystray
- python39Packages.ueberzug
- python39Packages.xlib
- python39Packages.xvfbwrapper
- raiseorlaunch
- safeeyes
- selinux-sandbox
- solaar
- sublime-music
- sway-contrib.inactive-windows-transparency
- sysprof
- x11docker
- x2goserver
- xf86_input_cmt
- xf86_input_wacom
- xf86_video_nested
- xkb-switch-i3
- xkeysnail
- xorg.xf86inputevdev
- xorg.xf86inputjoystick
- xorg.xf86inputkeyboard
- xorg.xf86inputlibinput
- xorg.xf86inputmouse
- xorg.xf86inputsynaptics
- xorg.xf86inputvoid
- xorg.xf86videoapm
- xorg.xf86videoast
- xorg.xf86videocirrus
- xorg.xf86videodummy
- xorg.xf86videofbdev
- xorg.xf86videoi128
- xorg.xf86videoi740
- xorg.xf86videomga
- xorg.xf86videoneomagic
- xorg.xf86videoomap
- xorg.xf86videoopenchrome
- xorg.xf86videor128
- xorg.xf86videorendition
- xorg.xf86videosisusb
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xf86videotdfx
- xorg.xf86videotrident
- xorg.xf86videov4l
- xorg.xf86videovboxvideo
- xorg.xf86videovesa
- xorg.xinit
- xorg.xorgserver
- xvfb-run

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129812` at a888c7fb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- plover.stable
- vdrPlugins.vaapidevice

  11 packages failed to build:

- flashfocus <https://gist.github.com/94148174ce82343ec107261d771bbcd1>
- libadwaita <https://gist.github.com/49051d0b63e0b60e1720933039a40bb5>
- vimiv <https://gist.github.com/050a5bfc287a0307694bf4decf436c60>
- xorg.xf86videoark <https://gist.github.com/e82fdc0edc077b5612c45d99cd80f85d>
- xorg.xf86videogeode <https://gist.github.com/093341a70d0c8340818aadcee5731f15>
- xorg.xf86videoglide <https://gist.github.com/e841582a901f250dbb73ef4916bcd6d9>
- xorg.xf86videonewport <https://gist.github.com/69a380a25e16f17418343c3758d40aa8>
- xorg.xf86videos3virge <https://gist.github.com/cc241dea25034c255609a8238c33db65>
- xorg.xf86videosavage <https://gist.github.com/9e0220e6e71d5d2e57a8192dd181debb>
- xorg.xf86videovoodoo <https://gist.github.com/f84555d4d2116d3ead3e65b4f285a95d>
- xorg.xf86videowsfb <https://gist.github.com/242816a6ba729e7cfbe2eb88c968a90c>

  300 packages skipped due to time constraints:

- adapta-gtk-theme
- akira-unstable
- almanah
- apostrophe
- authenticator
- balsa
- banking
- baobab (gnome.baobab)
- bottles
- caerbannog
- ...

  125 packages built successfully:

- alttab
- amtk
- autokey
- autotiling
- bamf
- bumblebee
- dockbarx
- flatpak
- flent
- frame
- geis
- girara
- gjs (gnome.gjs)
- gnome.devhelp
- gnome.gdm
- gnome.gnome-clocks
- gnome.gnome-user-share
- gtksourceview (gnome.gtksourceview ,gtksourceview3 ,xfce.gtksourceview)
- gtksourceview4 (gnome.gtksourceview4)
- libdazzle (gnome.libdazzle)
- gnome.mutter334 (pantheon.mutter)
- gnome.nautilus
- grail
- i3
- i3-balance-workspace
- i3-layout-manager
- i3-resurrect
- i3-wk-switch
- i3altlayout
- joystickwake
- libhandy
- libhandy_0
- lutris
- lutris-free
- lutris-unwrapped
- ostree
- pa_applet
- pantheon.elementary-dock
- pantheon.gala
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- paperwork
- perl530Packages.Gtk3ImageView
- perl532Packages.Gtk3ImageView
- perl532Packages.OpenGL
- powerline (python38Packages.powerline)
- python38Packages.dogtail
- python38Packages.ewmh
- python38Packages.i3ipc
- python38Packages.liblarch
- python38Packages.py3status
- python38Packages.pynput
- python38Packages.pystray
- ueberzug (python38Packages.ueberzug)
- python38Packages.xlib
- python38Packages.xvfbwrapper
- python39Packages.dogtail
- python39Packages.ewmh
- python39Packages.i3ipc
- python39Packages.liblarch
- python39Packages.powerline
- python39Packages.py3status
- python39Packages.pynput
- python39Packages.pystray
- python39Packages.ueberzug
- python39Packages.xlib
- python39Packages.xvfbwrapper
- raiseorlaunch
- safeeyes
- selinux-sandbox
- solaar
- sublime-music
- sway-contrib.inactive-windows-transparency
- sysprof
- x11docker
- x2goserver
- xdummy
- xf86_input_cmt
- xf86_input_wacom
- xf86_video_nested
- xkb-switch-i3
- xkeysnail
- xorg.xf86inputevdev
- xorg.xf86inputjoystick
- xorg.xf86inputkeyboard
- xorg.xf86inputlibinput
- xorg.xf86inputmouse
- xorg.xf86inputsynaptics
- xorg.xf86inputvmmouse
- xorg.xf86inputvoid
- xorg.xf86videoapm
- xorg.xf86videoast
- xorg.xf86videocirrus
- xorg.xf86videodummy
- xorg.xf86videofbdev
- xorg.xf86videoi128
- xorg.xf86videoi740
- xorg.xf86videoneomagic
- xorg.xf86videoomap
- xorg.xf86videor128
- xorg.xf86videorendition
- xorg.xf86videosiliconmotion
- xorg.xf86videosisusb
- xorg.xf86videosuncg6
- xorg.xf86videosunffb
- xorg.xf86videosunleo
- xorg.xf86videotdfx
- xorg.xf86videov4l
- xorg.xf86videovboxvideo
- xorg.xf86videovesa
- xorg.xinit
- xorg.xorgserver
- xvfb-run

  52 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2079:5:
```
     |
2079 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2424:5:
```
     |
2424 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2514:5:
```
     |
2514 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2439:5:
```
     |
2439 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2559:5:
```
     |
2559 |     meta.platforms = lib.platforms.unix;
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

Near pkgs/servers/x11/xorg/default.nix:2184:5:
```
     |
2184 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2424:5:
```
     |
2424 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2559:5:
```
     |
2559 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2499:5:
```
     |
2499 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2649:5:
```
     |
2649 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2529:5:
```
     |
2529 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2229:5:
```
     |
2229 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2574:5:
```
     |
2574 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2439:5:
```
     |
2439 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2139:5:
```
     |
2139 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2049:5:
```
     |
2049 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2649:5:
```
     |
2649 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2349:5:
```
     |
2349 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2349:5:
```
     |
2349 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2634:5:
```
     |
2634 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1974:5:
```
     |
1974 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2499:5:
```
     |
2499 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2049:5:
```
     |
2049 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2514:5:
```
     |
2514 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2634:5:
```
     |
2634 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2319:5:
```
     |
2319 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2574:5:
```
     |
2574 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2289:5:
```
     |
2289 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2079:5:
```
     |
2079 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2289:5:
```
     |
2289 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2544:5:
```
     |
2544 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2109:5:
```
     |
2109 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2154:5:
```
     |
2154 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2109:5:
```
     |
2109 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1974:5:
```
     |
1974 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2139:5:
```
     |
2139 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2604:5:
```
     |
2604 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2529:5:
```
     |
2529 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2364:5:
```
     |
2364 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2364:5:
```
     |
2364 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2259:5:
```
     |
2259 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2169:5:
```
     |
2169 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2169:5:
```
     |
2169 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2604:5:
```
     |
2604 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2154:5:
```
     |
2154 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2304:5:
```
     |
2304 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2259:5:
```
     |
2259 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2544:5:
```
     |
2544 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2319:5:
```
     |
2319 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:2229:5:
```
     |
2229 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:2304:5:
```
     |
2304 |     meta.platforms = lib.platforms.unix;
     |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
