From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: build without update-smart-drivedb
Date: Wed, 10 Jan 2024 18:59:27 +0000
Message-ID: <256144.c1885445312@nixpkgs.nixlore.dev>
In-Reply-To: <256144@nixpkgs.nixlore.dev>
References: <256144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256144#issuecomment-1885445312
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lxterminal died and i forgot about the PR, but better late than never

Result of `nixpkgs-review pr 256144` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- libvmi
- linuxKernel.packages.linux_latest_libre.zfs
- linuxKernel.packages.linux_latest_libre.zfsStable
- linuxKernel.packages.linux_latest_libre.zfsUnstable
- linuxKernel.packages.linux_testing_bcachefs.zfs
- linuxKernel.packages.linux_testing_bcachefs.zfsStable
- linuxKernel.packages.linux_testing_bcachefs.zfsUnstable
- linuxPackages_latest-libre.zfs
- linuxPackages_latest-libre.zfsStable
- linuxPackages_latest-libre.zfsUnstable
- linuxPackages_latest.zfs
- linuxPackages_latest.zfsStable
- linuxPackages_latest.zfsUnstable
- linuxPackages_testing_bcachefs.zfs
- linuxPackages_testing_bcachefs.zfsStable
- linuxPackages_testing_bcachefs.zfsUnstable
- minishift
- partition-manager
- rubyPackages_2_7.ruby-libvirt
- rubyPackages_3_0.ruby-libvirt

  1 package failed to build:

- multipass

  98 packages built:

- appvm
- booster
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- check_smartmon
- check_zfs
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome.gnome-boxes
- gnomeExtensions.freon
- gsmartcontrol
- guestfs-tools
- haskellPackages.libvirt-hs
- haskellPackages.libvirt-hs.doc
- hddfancontrol
- hddfancontrol.dist
- hw-probe
- libguestfs
- librenms
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- linuxKernel.packages.linux_4_19.zfs (linuxKernel.packages.linux_4_19.zfsStable ,linuxKernel.packages.linux_4_19.zfsUnstable)
- linuxPackages_4_19_hardened.zfs (linuxKernel.packages.linux_4_19_hardened.zfs ,linuxPackages_4_19_hardened.zfsStable ,linuxPackages_4_19_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_10.zfs (linuxKernel.packages.linux_5_10.zfsStable ,linuxKernel.packages.linux_5_10.zfsUnstable)
- linuxPackages_5_10_hardened.zfs (linuxKernel.packages.linux_5_10_hardened.zfs ,linuxPackages_5_10_hardened.zfsStable ,linuxPackages_5_10_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_15.zfs (linuxKernel.packages.linux_5_15.zfsStable ,linuxKernel.packages.linux_5_15.zfsUnstable)
- linuxPackages_5_15_hardened.zfs (linuxKernel.packages.linux_5_15_hardened.zfs ,linuxPackages_5_15_hardened.zfsStable ,linuxPackages_5_15_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_4.zfs (linuxKernel.packages.linux_5_4.zfsStable ,linuxKernel.packages.linux_5_4.zfsUnstable)
- linuxPackages_5_4_hardened.zfs (linuxKernel.packages.linux_5_4_hardened.zfs ,linuxPackages_5_4_hardened.zfsStable ,linuxPackages_5_4_hardened.zfsUnstable)
- linuxPackages.zfs (linuxKernel.packages.linux_6_1.zfs ,linuxPackages.zfsStable ,linuxPackages.zfsUnstable)
- linuxPackages_hardened.zfs (linuxPackages_6_1_hardened.zfs ,linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)
- linuxKernel.packages.linux_6_5.zfs (linuxKernel.packages.linux_6_5.zfsStable ,linuxKernel.packages.linux_6_5.zfsUnstable)
- linuxPackages_6_5_hardened.zfs (linuxKernel.packages.linux_6_5_hardened.zfs ,linuxPackages_6_5_hardened.zfsStable ,linuxPackages_6_5_hardened.zfsUnstable)
- linuxPackages-libre.zfs (linuxKernel.packages.linux_libre.zfs ,linuxPackages-libre.zfsStable ,linuxPackages-libre.zfsUnstable)
- linuxPackages_lqx.zfs (linuxKernel.packages.linux_lqx.zfs ,linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
- linuxPackages_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfs ,linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)
- linuxPackages_xanmod_latest.zfs (linuxKernel.packages.linux_xanmod_latest.zfs ,linuxPackages_xanmod_latest.zfsStable ,linuxPackages_xanmod_latest.zfsUnstable ,linuxPackages_xanmod_stable.zfs ,linuxPackages_xanmod_stable.zfsStable ,linuxPackages_xanmod_stable.zfsUnstable)
- linuxPackages_zen.zfs (linuxKernel.packages.linux_zen.zfs ,linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)
- mgmt
- minikube
- nixops_unstable
- nixops_unstable.dist
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- python310Packages.guestfs
- python310Packages.guestfs.dist
- python310Packages.libvirt
- python310Packages.libvirt.dist
- python310Packages.py-libzfs
- python310Packages.py-libzfs.dist
- python310Packages.pysmart
- python310Packages.pysmart.dist
- python311Packages.guestfs
- python311Packages.guestfs.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- python311Packages.py-libzfs
- python311Packages.py-libzfs.dist
- python311Packages.pysmart
- python311Packages.pysmart.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- rubyPackages.ruby-libvirt (rubyPackages_3_1.ruby-libvirt)
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
- sanoid
- smartmontools
- tlp
- vagrant
- virt-manager
- virt-manager-qt
- virt-manager.dist
- virt-top
- virt-viewer
- zfs (zfsStable ,zfsUnstable)
- zfs.dev (zfsStable.dev ,zfsUnstable.dev)
- zfstools
- zpool-auto-expand-partitions
- zxfer

multipass [builds on hydra](https://hydra.nixos.org/build/245029905), but failed with
```
g++: fatal error: Killed signal terminated program cc1plus
```
Rebuilding it worked, likely a OOM error
