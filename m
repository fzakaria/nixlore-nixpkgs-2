From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.10.0 -> 0.11.0
Date: Mon, 30 Aug 2021 09:02:25 +0000
Message-ID: <136144.c908171629@nixpkgs.nixlore.dev>
In-Reply-To: <136144@nixpkgs.nixlore.dev>
References: <136144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136144#issuecomment-908171629
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136144` at c2f56cea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- collectd
- collectd-data
- libvmi
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  4 packages skipped due to time constraints:

- gnome.gnome-boxes
- qemu_full
- remmina
- virt-manager-qt

  22 packages built successfully:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python39Packages.cot)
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

Result of `nixpkgs-review pr 136144` at c2f56cea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  25 packages skipped due to time constraints:

- aqemu
- cloud-init
- collectd
- collectd-data
- diffoscope
- gnome.gnome-boxes
- libguestfs
- linuxPackages-libre.virtualbox
- linuxPackages_hardened.virtualbox (linuxPackages_5_10_hardened.virtualbox)
- linuxPackages_latest-libre.virtualbox
- ...

  32 packages built successfully:

- alpine-make-vm-image
- cloud-utils
- cot (python39Packages.cot)
- libvmi
- lima
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_13.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_zen.virtualbox
- open-watcom-bin
- out-of-tree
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
