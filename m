From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] spice-vdagent: 0.20.0 -> 0.21.0 && spice-protocol: 0.14.1 -> 0.14.3
Date: Tue, 20 Apr 2021 17:45:03 +0000
Message-ID: <119950.c823476331@nixpkgs.nixlore.dev>
In-Reply-To: <119950@nixpkgs.nixlore.dev>
References: <119950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119950#issuecomment-823476331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119950` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- virt-manager-qt

1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  6 packages failed to build and are new build failures:

- linuxPackages_5_11.virtualbox: log was empty
- (linuxPackages_latest.virtualbox): log was empty
- linuxPackages_latest-libre.virtualbox: log was empty
- linuxPackages_latest_hardened.virtualbox: log was empty
- linuxPackages_latest_xen_dom0.virtualbox: log was empty
- linuxPackages_latest_xen_dom0_hardened.virtualbox: log was empty

56 packages built:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- gnome3.gnome-boxes
- libguestfs
- libvmi
- linuxPackages-libre.virtualbox
- linuxPackages.virtualbox (linuxPackages_5_4.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_10.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xen_dom0.virtualbox
- linuxPackages_xen_dom0_hardened.virtualbox
- linuxPackages_zen.virtualbox
- looking-glass-client
- multibootusb
- open-watcom-bin
- out-of-tree
- python27Packages.guestfs
- python37Packages.cot
- python37Packages.guestfs
- python38Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qemu_test
- qemu_xen (qemu_xen_4_8)
- qemu_xen-light (qemu_xen_4_8-light)
- qemu_xen_4_10
- qemu_xen_4_10-light
- qtemu
- qubes-core-vchan-xen
- remmina
- spice
- spice-gtk
- spice-protocol
- spice-vdagent
- vagrant
- virt-manager
- virt-viewer
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- x11spice
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_8-vanilla ,xen_4_8)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_8-slim ,xen_4_8-slim)
- xen_4_10-slim (xenPackages.xen_4_10-slim)
- xen_4_10 (xenPackages.xen_4_10-vanilla)
- xorg.xf86videoqxl
