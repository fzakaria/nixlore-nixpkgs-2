From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] mesa: fix datadir location
Date: Sat, 24 Jul 2021 17:20:11 +0000
Message-ID: <131340.c886082991@nixpkgs.nixlore.dev>
In-Reply-To: <131340@nixpkgs.nixlore.dev>
References: <131340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131340#issuecomment-886082991
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131340` at 2e6916f9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- dockbarx
- electron_3
- electron_4
- electron_5
- hydrus
- ib-controller
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- natron
- obinskit
- plover.stable
- vdrPlugins.vaapidevice
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin

  984 packages skipped due to time constraints:

- Sylk
- _1password-gui
- adapta-gtk-theme
- akira-unstable
- almanah
- alpine-make-vm-image
- altair
- alttab
- amtk
- anbox
- ...

  14 packages built successfully:

- cogl (gnome.cogl)
- driversi686Linux.mesa
- egl-wayland
- mesa
- primusLib
- python38Packages.xvfbwrapper
- python39Packages.xvfbwrapper
- selinux-sandbox
- virglrenderer
- xdummy
- xorg.xf86videodummy
- xorg.xinit
- xorg.xorgserver
- xwayland

  1 suggestion:

- warning: unused-argument

Unused argument: `enableRadv`.
Near pkgs/development/libraries/mesa/default.nix:8:3:
```
  |
8 | , enableRadv ? true
  |   ^
```
--------

Result of `nixpkgs-review pr 131340` at 2e6916f9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- asymptote
- dockbarx
- electron_3
- electron_4
- electron_5
- exodus
- forge
- gtkd
- hydrus
- ib-controller
- natron
- plover.stable
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- rocm-opencl-icd
- rocm-opencl-runtime
- spotifywm
- tilix
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin

  757 packages skipped due to time constraints:

- adapta-gtk-theme
- akira-unstable
- almanah
- alpine-make-vm-image
- alttab
- amtk
- anbox
- anki
- ankisyncd
- apostrophe
- ...

  15 packages built successfully:

- cogl (gnome.cogl)
- egl-wayland
- mesa
- python38Packages.ewmh
- python38Packages.xlib
- python38Packages.xvfbwrapper
- python39Packages.ewmh
- python39Packages.xlib
- python39Packages.xvfbwrapper
- selinux-sandbox
- virglrenderer
- xorg.xf86videodummy
- xorg.xinit
- xorg.xorgserver
- xwayland
