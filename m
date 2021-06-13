From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice: 0.14.2 -> 0.15.0
Date: Sun, 13 Jun 2021 15:25:43 +0000
Message-ID: <126745.c860228694@nixpkgs.nixlore.dev>
In-Reply-To: <126745@nixpkgs.nixlore.dev>
References: <126745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126745#issuecomment-860228694
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126745` at 05c0b157 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  19 packages skipped due to time constraints:

- aqemu
- cloud-init
- diffoscope
- gnome.gnome-boxes
- linuxPackages-libre.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_latest-libre.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- multibootusb
- ...

  25 packages built successfully:

- alpine-make-vm-image
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_5_12.virtualbox (linuxPackages_latest.virtualbox)
- linuxPackages_5_4.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_zen.virtualbox
- open-watcom-bin
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- solo5
- spice
- vagrant
- virtualboxHardened
- x11spice

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/spice/default.nix:93:5:
```
   |
93 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 126745` at 05c0b157 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  1 package skipped due to time constraints:

- qemu_full

  20 packages built successfully:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- gnome.gnome-boxes
- libguestfs
- multibootusb
- out-of-tree
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qtemu
- solo5
- spice
- vagrant
- x11spice
