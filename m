From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.11 -> 2.1.12
Date: Thu, 08 Jun 2023 11:25:47 +0000
Message-ID: <236459.c1582409923@nixpkgs.nixlore.dev>
In-Reply-To: <236459@nixpkgs.nixlore.dev>
References: <236459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236459#issuecomment-1582409923
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 236459` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages marked as broken and skipped:

- libvmi
- linuxKernel.packages.hardkernel_4_14.zfs
- linuxKernel.packages.hardkernel_4_14.zfsStable
- linuxKernel.packages.linux_4_14_hardened.zfs
- linuxKernel.packages.linux_4_14_hardened.zfsStable
- linuxKernel.packages.linux_4_19_hardened.zfs
- linuxKernel.packages.linux_4_19_hardened.zfsStable
- linuxKernel.packages.linux_5_4_hardened.zfs
- linuxKernel.packages.linux_5_4_hardened.zfsStable
- linuxPackages_4_14_hardened.zfs
- linuxPackages_4_14_hardened.zfsStable
- linuxPackages_4_19_hardened.zfs
- linuxPackages_4_19_hardened.zfsStable
- linuxPackages_5_4_hardened.zfs
- linuxPackages_5_4_hardened.zfsStable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- rubyPackages_2_7.ruby-libvirt

  1 package failed to build:

- linuxPackages_testing_bcachefs.zfs (linuxKernel.packages.linux_testing_bcachefs.zfs ,linuxPackages_testing_bcachefs.zfsStable)

  85 packages built:

- appvm
- booster
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- check_zfs
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome.gnome-boxes
- guestfs-tools
- haskellPackages.libvirt-hs
- haskellPackages.libvirt-hs.doc
- libguestfs
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- linuxKernel.packages.linux_4_14.zfs (linuxKernel.packages.linux_4_14.zfsStable)
- linuxKernel.packages.linux_4_19.zfs (linuxKernel.packages.linux_4_19.zfsStable)
- linuxKernel.packages.linux_5_10.zfs (linuxKernel.packages.linux_5_10.zfsStable)
- linuxPackages_5_10_hardened.zfs (linuxKernel.packages.linux_5_10_hardened.zfs ,linuxPackages_5_10_hardened.zfsStable)
- linuxKernel.packages.linux_5_15.zfs (linuxKernel.packages.linux_5_15.zfsStable)
- linuxPackages_5_15_hardened.zfs (linuxKernel.packages.linux_5_15_hardened.zfs ,linuxPackages_5_15_hardened.zfsStable)
- linuxKernel.packages.linux_5_4.zfs (linuxKernel.packages.linux_5_4.zfsStable)
- linuxPackages.zfs (linuxKernel.packages.linux_6_1.zfs ,linuxPackages.zfsStable)
- linuxPackages_hardened.zfs (linuxPackages_6_1_hardened.zfs ,linuxPackages_hardened.zfsStable)
- linuxPackages_latest.zfs (linuxKernel.packages.linux_6_3.zfs ,linuxPackages_latest.zfsStable)
- linuxPackages_latest-libre.zfs (linuxKernel.packages.linux_latest_libre.zfs ,linuxPackages_latest-libre.zfsStable)
- linuxPackages-libre.zfs (linuxKernel.packages.linux_libre.zfs ,linuxPackages-libre.zfsStable)
- linuxPackages_lqx.zfs (linuxKernel.packages.linux_lqx.zfs ,linuxPackages_lqx.zfsStable)
- linuxPackages_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfs ,linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod_latest.zfs (linuxKernel.packages.linux_xanmod_latest.zfs ,linuxPackages_xanmod_latest.zfsStable ,linuxPackages_xanmod_stable.zfs ,linuxPackages_xanmod_stable.zfsStable)
- linuxPackages_zen.zfs (linuxKernel.packages.linux_zen.zfs ,linuxPackages_zen.zfsStable)
- mgmt
- minikube
- minishift
- multipass
- nixops_unstable
- partition-manager
- perl534Packages.SysVirt
- perl534Packages.SysVirt.devdoc
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python310Packages.libvirt
- python310Packages.libvirt.dist
- python310Packages.py-libzfs
- python310Packages.py-libzfs.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python311Packages.py-libzfs
- python311Packages.py-libzfs.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- rubyPackages.ruby-libvirt (rubyPackages_3_1.ruby-libvirt)
- rubyPackages_3_0.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sanoid
- vagrant
- virt-manager
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer
- zfs (zfsStable)
- zfs.dev (zfsStable.dev)
- zfstools
- zpool-auto-expand-partitions
- zxfer
