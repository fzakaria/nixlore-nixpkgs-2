From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-protocol: 0.14.1 -> 0.14.3
Date: Fri, 16 Apr 2021 15:36:38 +0000
Message-ID: <119614.c821262231@nixpkgs.nixlore.dev>
In-Reply-To: <119614@nixpkgs.nixlore.dev>
References: <119614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119614#issuecomment-821262231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119614` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- aqemu
- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

  8 packages failed to build and already failed to build on hydra master:

- cot: log was empty
- libvmi: log was empty
- python39Packages.cot: log was empty
- qemu_xen: log was empty
- qemu_xen-light: log was empty
- qubes-core-vchan-xen: log was empty
- xen: log was empty
- xen-slim: log was empty

  9 packages failed to build and are new build failures:

- (python38Packages.cot): log was empty
- (qemu_xen_4_10): log was empty
- (qemu_xen_4_10-light): log was empty
- (xenPackages.xen-vanilla: log was empty
- ,xenPackages.xen_4_10-vanilla: log was empty
- ,xen_4_10): log was empty
- (xenPackages.xen-slim: log was empty
- ,xenPackages.xen_4_10-slim: log was empty
- ,xen_4_10-slim): log was empty

47 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- gnome3.gnome-boxes
- libguestfs
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_11.virtualbox (linuxPackages_latest.virtualbox)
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
- open-watcom-bin
- out-of-tree
- python38Packages.guestfs
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qtemu
- remmina
- solo5
- spice
- spice-gtk
- spice-protocol
- spice-vdagent
- vagrant
- virt-manager
- virt-manager-qt
- virt-viewer
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- x11spice
- xorg.xf86videoqxl
