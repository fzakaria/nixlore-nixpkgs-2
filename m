From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] zfs: 2.1.3 -> 2.1.4
Date: Fri, 25 Mar 2022 23:27:20 +0000
Message-ID: <165774.r922212663@nixpkgs.nixlore.dev>
In-Reply-To: <165774@nixpkgs.nixlore.dev>
References: <165774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165774#pullrequestreview-922212663
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 165774 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  9 packages marked as broken and skipped:

- bareos
- libvirt_5_9_0
- libvmi
- linuxKernel.packages.hardkernel_4_14.zfs
- linuxKernel.packages.hardkernel_4_14.zfsStable
- linuxKernel.packages.hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable    58 packages built:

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
- haskellPackages.libzfs
- libceph
- libguestfs
- libvirt
- libvirt-glib
- linuxKernel.packages.linux_4_14.zfs (linuxKernel.packages.linux_4_14.zfsStable ,linuxKernel.packages.linux_4_14.zfsUnstable)
- linuxPackages_4_14_hardened.zfs (linuxKernel.packages.linux_4_14_hardened.zfs ,linuxPackages_4_14_hardened.zfsStable ,linuxPackages_4_14_hardened.zfsUnstable)
- linuxKernel.packages.linux_4_19.zfs (linuxKernel.packages.linux_4_19.zfsStable ,linuxKernel.packages.linux_4_19.zfsUnstable)
- linuxPackages_4_19_hardened.zfs (linuxKernel.packages.linux_4_19_hardened.zfs ,linuxPackages_4_19_hardened.zfsStable ,linuxPackages_4_19_hardened.zfsUnstable)
- linuxKernel.packages.linux_4_9.zfs (linuxKernel.packages.linux_4_9.zfsStable ,linuxKernel.packages.linux_4_9.zfsUnstable)
- linuxPackages.zfs (linuxKernel.packages.linux_5_10.zfs ,linuxPackages.zfsStable ,linuxPackages.zfsUnstable)
- linuxPackages_hardened.zfs (linuxPackages_5_10_hardened.zfs ,linuxPackages_hardened.zfsStable ,linuxPackages_hardened.zfsUnstable)
- linuxKernel.packages.linux_5_15.zfs (linuxKernel.packages.linux_5_15.zfsStable ,linuxKernel.packages.linux_5_15.zfsUnstable)
- linuxPackages_5_15_hardened.zfs (linuxKernel.packages.linux_5_15_hardened.zfs ,linuxPackages_5_15_hardened.zfsStable ,linuxPackages_5_15_hardened.zfsUnstable)
- linuxPackages_latest.zfs (linuxKernel.packages.linux_5_16.zfs ,linuxPackages_latest.zfsStable ,linuxPackages_latest.zfsUnstable)
- linuxKernel.packages.linux_5_4.zfs (linuxKernel.packages.linux_5_4.zfsStable ,linuxKernel.packages.linux_5_4.zfsUnstable)
- linuxPackages_5_4_hardened.zfs (linuxKernel.packages.linux_5_4_hardened.zfs ,linuxPackages_5_4_hardened.zfsStable ,linuxPackages_5_4_hardened.zfsUnstable)
- linuxPackages_latest-libre.zfs (linuxKernel.packages.linux_latest_libre.zfs ,linuxPackages_latest-libre.zfsStable ,linuxPackages_latest-libre.zfsUnstable)
- linuxPackages-libre.zfs (linuxKernel.packages.linux_libre.zfs ,linuxPackages-libre.zfsStable ,linuxPackages-libre.zfsUnstable)
- linuxPackages_lqx.zfs (linuxKernel.packages.linux_lqx.zfs ,linuxPackages_lqx.zfsStable ,linuxPackages_lqx.zfsUnstable)
- linuxPackages_testing_bcachefs.zfs (linuxKernel.packages.linux_testing_bcachefs.zfs ,linuxPackages_testing_bcachefs.zfsStable ,linuxPackages_testing_bcachefs.zfsUnstable)
- linuxPackages_xanmod.zfs (linuxKernel.packages.linux_xanmod.zfs ,linuxPackages_xanmod.zfsStable ,linuxPackages_xanmod.zfsUnstable)
- linuxPackages_zen.zfs (linuxKernel.packages.linux_zen.zfs ,linuxPackages_zen.zfsStable ,linuxPackages_zen.zfsUnstable)
- minikube
- minishift
- nixopsUnstable
- partition-manager
- perl532Packages.SysVirt
- perl534Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python39Packages.guestfs
- python39Packages.libvirt
- qemu_full
- rubyPackages.ruby-libvirt (rubyPackages_2_7.ruby-libvirt)
- rubyPackages_3_0.ruby-libvirt
- sambaFull (samba4Full)
- sanoid
- terraform-full
- terraform-providers.libvirt
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst
- zfs (zfsStable ,zfsUnstable)
- zfstools

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
