From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorgserver: override build OS name
Date: Tue, 13 Jul 2021 10:03:47 +0000
Message-ID: <130080.c878954139@nixpkgs.nixlore.dev>
In-Reply-To: <130080@nixpkgs.nixlore.dev>
References: <130080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130080#issuecomment-878954139
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130080` at 6c7d1df4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- easyeffects
- gtkd
- plover.stable
- tilix

  11 packages failed to build:

- flashfocus <https://gist.github.com/f39d8ade38f90ae92f8544f7a7e79df7>
- libadwaita <https://gist.github.com/0eecd00185bda57b224ee6af10d148d1>
- vimiv <https://gist.github.com/4de508dfffb2fa9d6d5c82ca126d3ee1>
- xorg.xf86videoark <https://gist.github.com/e2628e780ac29170589804bc030f0d2e>
- xorg.xf86videogeode <https://gist.github.com/3a385746b5353b4677390d3542a2757e>
- xorg.xf86videoglide <https://gist.github.com/311193d65c523fb2745cc659dab662e1>
- xorg.xf86videonewport <https://gist.github.com/bf130e9de50086a6821523721f8c02c1>
- xorg.xf86videos3virge <https://gist.github.com/694aec4e0b56757ebd5a0aa110d8f454>
- xorg.xf86videosavage <https://gist.github.com/1d7049f4796d0343f0a16cef5a70b5d1>
- xorg.xf86videovoodoo <https://gist.github.com/c380a6c81ba8b975e2ec91aa988bffd3>
- xorg.xf86videowsfb <https://gist.github.com/6eed26ce6b13c7e3e6c49851c0b77a41>

  268 packages skipped due to time constraints:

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

  123 packages built successfully:

- alttab
- amtk
- autokey
- autotiling
- bamf
- dockbarx
- flatpak
- flent
- frame
- geis
- girara
- gjs (gnome.gjs)
- gnome.accerciser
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
- xorg.xf86videoxgi
- xorg.xinit
- xorg.xorgserver
- xvfb-run

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130080` at 6c7d1df4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- plover.stable
- vdrPlugins.vaapidevice

  11 packages failed to build:

- flashfocus <https://gist.github.com/1ae944569524b656642730c2d304f0db>
- libhandy_0 <https://gist.github.com/e21d15eadb1bc5c34d8493540acbf2f8>
- vimiv <https://gist.github.com/9199cab2d2a1f58cf7d189c49b26bf0b>
- xorg.xf86videoark <https://gist.github.com/8d738c38a6bd989f0245f65a560bc07f>
- xorg.xf86videogeode <https://gist.github.com/4ab6234256517f8905e6fec87aac1e3d>
- xorg.xf86videoglide <https://gist.github.com/9851399100e9f864e6d83d13484412ac>
- xorg.xf86videonewport <https://gist.github.com/fbfae07fd117894ab2ce440967fceca0>
- xorg.xf86videos3virge <https://gist.github.com/51dc0033b3628164f576db9dccacb1f5>
- xorg.xf86videosavage <https://gist.github.com/4588424206cbf4764206f14deb4826c3>
- xorg.xf86videovoodoo <https://gist.github.com/d03986a63d703b61e8d201781b36c652>
- xorg.xf86videowsfb <https://gist.github.com/ae7adc642a527887f823e38b11871c05>

  298 packages skipped due to time constraints:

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
- libadwaita
- libhandy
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
- xorg.xf86videotrident
- xorg.xf86videov4l
- xorg.xf86videovboxvideo
- xorg.xf86videovesa
- xorg.xinit
- xorg.xorgserver
- xvfb-run

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
