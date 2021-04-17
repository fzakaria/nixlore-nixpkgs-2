From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-protocol: 0.14.1 -> 0.14.3
Date: Sat, 17 Apr 2021 08:14:05 +0000
Message-ID: <119614.c821787397@nixpkgs.nixlore.dev>
In-Reply-To: <119614@nixpkgs.nixlore.dev>
References: <119614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119614#issuecomment-821787397
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues with `python3Packages.cot` have been solved by #119616 and the issues with Xen does not seems to be related to this change (#108479).

A run of nixpkgs-review currently gives me:
Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- aqemu
- linuxPackages-libre.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

  6 packages failed to build:

- libvmi
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- xen
- xen-slim

  52 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- gnome3.gnome-boxes
- kvm (qemu_kvm)
- libguestfs
- libguestfs-with-appliance
- linuxPackages.virtualbox
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_11.virtualbox
- linuxPackages_5_4.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_xen_dom0.virtualbox
- linuxPackages_latest_xen_dom0_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_xen_dom0.virtualbox
- linuxPackages_xen_dom0_hardened.virtualbox
- linuxPackages_zen.virtualbox
- looking-glass-client
- ocamlPackages.ocaml-freestanding
- open-watcom-bin
- out-of-tree
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_full
- qtemu
- remmina
- solo5
- spice
- spice-gtk (spice_gtk)
- spice-protocol (spice_protocol)
- spice-vdagent
- vagrant
- virtmanager (virt-manager)
- virtmanager-qt (virt-manager-qt)
- virtviewer (virt-viewer)
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- x11spice
- xorg.xf86videoqxl
