From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.4 -> 2.1.5
Date: Wed, 22 Jun 2022 21:18:03 +0000
Message-ID: <178632.c1163609115@nixpkgs.nixlore.dev>
In-Reply-To: <178632@nixpkgs.nixlore.dev>
References: <178632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178632#issuecomment-1163609115
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 178632` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- libvmi
- linuxKernel.packages.hardkernel_4_14.zfs
- linuxKernel.packages.hardkernel_4_14.zfsStable
- linuxKernel.packages.hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  2 packages failed to build:

- linuxPackages_testing_bcachefs.zfs (linuxKernel.packages.linux_testing_bcachefs.zfs ,linuxPackages_testing_bcachefs.zfsStable ,linuxPackages_testing_bcachefs.zfsUnstable)
- nixops_unstable

  60 packages built:

- appvm
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- collectd
- diffoscope
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome.gnome-boxes
- haskellPackages.libvirt-hs
- libceph
- libguestfs
- libvirt
- libvirt-glib
- linuxKernel.packages.linux_4_14.zfs (linuxKernel.packages.linux_4_14.zfsStable ,linuxKernel.packages.linux_4_14.zfsUnstable)
- linuxPackages_4_14_hardened.zfs (linuxKernel.packages.linux_4_14_hardened.zfs ,linuxPackages_4_14_hardened.zfsStable ,linuxPackages_4_14_hardened.zfsUnstable)
- linuxKernel.packages.linux_4_19.zfs (linuxKernel.packages.linux_4_19.zfsStable ,linuxKernel.packages.linux_4_19.zfsUnstable)
- linuxPackages_4_19_hardened.zfs (linuxKernel.packages.linux_4_19_hardened.zfs ,linuxPackages_4_19_hardened.zfsStable ,linuxPackages_4_19_hardened.zfsUnstable)
- linuxKernel.packages.linux_4_9.zfs (linuxKernel.packages.linux_4_9.zfsStable ,linuxKernel.packages.linux_4_9.zfsUnstable)
- linuxKernel.packages.linux_5_10.zfs (linuxKernel.packages.linux_5_10.zfsStable ,linuxKernel.packages.linux_5_10.zfsUnstable)
- linuxPackages_5_10_hardened.zfs (linuxKernel.packages.linux_5_10_hardened.zfs ,linuxPackages_5_10_hardened.zfsStable ,linuxPackages_5_10_hardened.zfsUnstable)
- linuxPackages.zfs (linuxKernel.packages.linux_5_15.zfs ,linuxPackages.zfsStable ,linuxPackages.zfsUnstable)
- linuxPackages_hardened.zfs (linuxPackages_5_15_hardened.zfs ,linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_17.zfs (linuxKernel.packages.linux_5_17.zfsStable ,linuxKernel.packages.linux_5_17.zfsUnstable)
- linuxPackages_5_17_hardened.zfs (linuxKernel.packages.linux_5_17_hardened.zfs ,linuxPackages_5_17_hardened.zfsStable ,linuxPackages_5_17_hardened.zfsUnstable)
- linuxPackages_latest.zfs (linuxKernel.packages.linux_5_18.zfs ,linuxPackages_latest.zfsStable ,linuxPackages_latest.zfsUnstable)
- linuxPackages_5_18_hardened.zfs (linuxKernel.packages.linux_5_18_hardened.zfs ,linuxPackages_5_18_hardened.zfsStable ,linuxPackages_5_18_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_4.zfs (linuxKernel.packages.linux_5_4.zfsStable ,linuxKernel.packages.linux_5_4.zfsUnstable)
- linuxPackages_5_4_hardened.zfs (linuxKernel.packages.linux_5_4_hardened.zfs ,linuxPackages_5_4_hardened.zfsStable ,linuxPackages_5_4_hardened.zfsUnstable)
- linuxPackages_latest-libre.zfs (linuxKernel.packages.linux_latest_libre.zfs ,linuxPackages_latest-libre.zfsStable ,linuxPackages_latest-libre.zfsUnstable)
- linuxPackages-libre.zfs (linuxKernel.packages.linux_libre.zfs ,linuxPackages-libre.zfsStable ,linuxPackages-libre.zfsUnstable)
- linuxPackages_lqx.zfs (linuxKernel.packages.linux_lqx.zfs ,linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
- linuxPackages_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfs ,linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)
- linuxPackages_xanmod_latest.zfs (linuxKernel.packages.linux_xanmod_latest.zfs ,linuxPackages_xanmod_latest.zfsStable ,linuxPackages_xanmod_latest.zfsUnstable)
- linuxPackages_zen.zfs (linuxKernel.packages.linux_zen.zfs ,linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)
- minikube
- minishift
- partition-manager
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- python310Packages.guestfs
- python310Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- qemu_full
- rubyPackages.ruby-libvirt (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_3_0.ruby-libvirt
- rubyPackages_3_1.ruby-libvirt
- sambaFull (samba4Full)
- sanoid
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst
- zfs (zfsStable ,zfsUnstable)
- zfstools
- zpool-auto-expand-partitions
