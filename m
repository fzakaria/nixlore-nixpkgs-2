From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.10.0 -> 0.11.0
Date: Tue, 17 Aug 2021 22:53:47 +0000
Message-ID: <134510.c900683719@nixpkgs.nixlore.dev>
In-Reply-To: <134510@nixpkgs.nixlore.dev>
References: <134510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134510#issuecomment-900683719
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134510` at 8faa3378 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  2 packages skipped due to time constraints:

- qemu_full
- virt-manager-qt

  24 packages built successfully:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python39Packages.cot)
- gnome.gnome-boxes
- libguestfs
- lima
- multibootusb
- out-of-tree
- python38Packages.cot
- python38Packages.guestfs
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qtemu
- remmina
- solo5
- spice-gtk
- usbredir
- vagrant
- virt-manager
- virt-viewer

  1 suggestion:

- warning: unused-argument

Unused argument: `cmake`.
Near pkgs/development/libraries/usbredir/default.nix:3:3:
```
  |
3 | , cmake
  |   ^
```
--------

Result of `nixpkgs-review pr 134510` at 8faa3378 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  23 packages skipped due to time constraints:

- aqemu
- cloud-init
- diffoscope
- gnome.gnome-boxes
- libguestfs
- libvmi
- linuxPackages-libre.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb
- out-of-tree
- ...

  32 packages built successfully:

- alpine-make-vm-image
- cloud-utils
- cot (python39Packages.cot)
- lima
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_hardened.virtualbox (linuxPackages_5_10_hardened.virtualbox)
- linuxPackages_5_13.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_zen.virtualbox
- open-watcom-bin
- python38Packages.cot
- qemu
- qemu-utils
- qubes-core-vchan-xen
- remmina
- solo5
- spice-gtk
- usbredir
- virt-manager
- virt-viewer
- virtualboxHardened
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)

  1 suggestion:

- warning: unused-argument

Unused argument: `cmake`.
Near pkgs/development/libraries/usbredir/default.nix:3:3:
```
  |
3 | , cmake
  |   ^
```
