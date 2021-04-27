From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: 1.9.4 -> 2.0
Date: Tue, 27 Apr 2021 00:56:09 +0000
Message-ID: <120576.c827233298@nixpkgs.nixlore.dev>
In-Reply-To: <120576@nixpkgs.nixlore.dev>
References: <120576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120576#issuecomment-827233298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 120576` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

16 packages marked as broken and skipped:

- bareos
- libvirt_5_9_0
- linuxPackages-libre.zfs
- linuxPackages-libre.zfsStable
- linuxPackages-libre.zfsUnstable
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- linuxPackages_latest-libre.zfs
- linuxPackages_latest-libre.zfsStable
- linuxPackages_latest-libre.zfsUnstable
- samba4Full
- sambaFull

  8 packages failed to build and already failed to build on hydra master:

- libvmi: log was empty
- qemu_xen: log was empty
- qemu_xen-light: log was empty
- qubes-core-vchan-xen: log was empty
- rubyPackages_3_0.ruby-libvirt: log was empty
- xen: log was empty
- xen-light: log was empty
- xen-slim: log was empty

  11 packages failed to build and are new build failures:

- (qemu_xen_4_10): log was empty
- (qemu_xen_4_10-light): log was empty
- (xenPackages.xen-vanilla: log was empty
- ,xenPackages.xen_4_10-vanilla: log was empty
- ,xen_4_10): log was empty
- (xenPackages.xen-light: log was empty
- ,xenPackages.xen_4_10-light: log was empty
- ,xen_4_10-light): log was empty
- (xenPackages.xen-slim: log was empty
- ,xenPackages.xen_4_10-slim: log was empty
- ,xen_4_10-slim): log was empty

74 packages built:

- ceph (ceph-dev)
- ceph-client
- collectd
- collectd-data
- dnstwist
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome3.gnome-boxes
- gnome3.gnome-nettool
- grml-zsh-config
- gsmartcontrol
- haskellPackages.libvirt-hs
- haskellPackages.libzfs
- inetutils
- libceph
- libguestfs
- libvirt
- libvirt-glib
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable ,linuxPackages_xen_dom0.zfs ,linuxPackages_xen_dom0.zfsStable)
- linuxPackages.zfsUnstable (linuxPackages_5_10.zfsUnstable ,linuxPackages_xen_dom0.zfsUnstable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable)
- linuxPackages_4_14.zfsUnstable
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable)
- linuxPackages_4_19.zfsUnstable
- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable)
- linuxPackages_4_4.zfsUnstable
- linuxPackages_4_9.zfs (linuxPackages_4_9.zfsStable)
- linuxPackages_4_9.zfsUnstable
- linuxPackages_5_11.zfs (linuxPackages_5_11.zfsStable ,linuxPackages_latest.zfs ,linuxPackages_latest.zfsStable ,linuxPackages_latest_xen_dom0.zfs ,linuxPackages_latest_xen_dom0.zfsStable)
- linuxPackages_5_11.zfsUnstable (linuxPackages_latest.zfsUnstable ,linuxPackages_latest_xen_dom0.zfsUnstable)
- linuxPackages_5_4.zfs (linuxPackages_5_4.zfsStable)
- linuxPackages_5_4.zfsUnstable
- linuxPackages_hardened.zfs (linuxPackages_hardened.zfsStable ,linuxPackages_xen_dom0_hardened.zfs ,linuxPackages_xen_dom0_hardened.zfsStable)
- linuxPackages_hardened.zfsUnstable (linuxPackages_xen_dom0_hardened.zfsUnstable)
- linuxPackages_latest_hardened.zfs (linuxPackages_latest_hardened.zfsStable ,linuxPackages_latest_xen_dom0_hardened.zfs ,linuxPackages_latest_xen_dom0_hardened.zfsStable)
- linuxPackages_latest_hardened.zfsUnstable (linuxPackages_latest_xen_dom0_hardened.zfsUnstable)
- linuxPackages_lqx.zfs (linuxPackages_lqx.zfsStable)
- linuxPackages_lqx.zfsUnstable
- linuxPackages_testing_bcachefs.zfs (linuxPackages_testing_bcachefs.zfsStable)
- linuxPackages_testing_bcachefs.zfsUnstable
- linuxPackages_xanmod.zfs (linuxPackages_xanmod.zfsStable)
- linuxPackages_xanmod.zfsUnstable
- linuxPackages_zen.zfs (linuxPackages_zen.zfsStable)
- linuxPackages_zen.zfsUnstable
- minikube
- minishift
- nixopsUnstable
- partition-manager
- perl530Packages.SysVirt
- perl532Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python38Packages.whois
- python39Packages.guestfs
- python39Packages.libvirt
- python39Packages.whois
- qemu_full
- rubyPackages.ruby-libvirt (rubyPackages_2_6.ruby-libvirt)
- rubyPackages_2_7.ruby-libvirt
- sanoid
- smartmontools
- terraform-full
- terraform-providers.libvirt
- tlp
- vagrant
- virt-manager
- virt-manager-qt
- virt-top
- virt-viewer
- virtlyst
- zfs (zfsStable)
- zfsUnstable
- zfstools

---

The build failures are probably unrelated because it is all xen which is broken with a lot of kernel modules.
