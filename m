From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: 1.9.4 -> 2.0
Date: Sun, 25 Apr 2021 05:17:20 +0000
Message-ID: <120576.c826256849@nixpkgs.nixlore.dev>
In-Reply-To: <120576@nixpkgs.nixlore.dev>
References: <120576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120576#issuecomment-826256849
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120576` at a8aab896 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
- ...

  4 packages failed to build:

- libvmi <https://gist.github.com/8f1a164ca0c8e1ecf19e5e8015377001>
- qubes-core-vchan-xen <https://gist.github.com/0802d4bfacbb6bde993bfa96fff5ae88>
- rubyPackages_3_0.ruby-libvirt <https://gist.github.com/8b1d82ab45b2e87c3e48dea621fc6394>
- xen <https://gist.github.com/edf474ab65ac343654c46cd78390614c> (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)

  44 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- gnome3.gnome-boxes
- libceph
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable)
- linuxPackages.zfsUnstable (linuxPackages_5_10.zfsUnstable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable)
- linuxPackages_4_14.zfsUnstable
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable)
- linuxPackages_4_19.zfsUnstable
- ...

  42 packages built successfully:

- collectd
- collectd-data
- dnstwist
- docker-machine-kvm
- docker-machine-kvm2
- easysnap
- gnome3.gnome-nettool
- grml-zsh-config
- gsmartcontrol
- haskellPackages.libvirt-hs
- haskellPackages.libzfs
- inetutils
- libguestfs
- libvirt
- libvirt-glib
- linuxPackages_xen_dom0.zfsUnstable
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
- rubyPackages.ruby-libvirt (rubyPackages_2_6.ruby-libvirt)
- rubyPackages_2_7.ruby-libvirt
- sanoid
- smartmontools
- terraform-providers.libvirt
- tlp
- vagrant
- virt-manager
- virt-top
- virt-viewer
- virtlyst
- zfs (zfsStable)
- zfsUnstable
- zfstools

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120576` at a8aab896 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages marked as broken and skipped:

- bareos
- libvirt_5_9_0
- libvmi
- linuxPackages-libre.zfs
- linuxPackages-libre.zfsStable
- linuxPackages-libre.zfsUnstable
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.zfs
- ...

  24 packages skipped due to time constraints:

- ceph (ceph-dev)
- ceph-client
- gnome3.gnome-boxes
- libceph
- linuxPackages.zfsUnstable (linuxPackages_5_10.zfsUnstable ,linuxPackages_xen_dom0.zfsUnstable)
- linuxPackages_4_14.zfs (linuxPackages_4_14.zfsStable)
- linuxPackages_4_19.zfs (linuxPackages_4_19.zfsStable)
- linuxPackages_4_19.zfsUnstable
- linuxPackages_4_4.zfs (linuxPackages_4_4.zfsStable)
- linuxPackages_4_4.zfsUnstable
- ...

  41 packages built successfully:

- collectd
- collectd-data
- dnstwist
- docker-machine-kvm
- docker-machine-kvm2
- gnome3.gnome-nettool
- grml-zsh-config
- gsmartcontrol
- haskellPackages.libvirt-hs
- haskellPackages.libzfs
- inetutils
- libguestfs
- libvirt
- libvirt-glib
- linuxPackages.zfs (linuxPackages.zfsStable ,linuxPackages_5_10.zfs ,linuxPackages_5_10.zfsStable ,linuxPackages_xen_dom0.zfs ,linuxPackages_xen_dom0.zfsStable)
- linuxPackages_4_14.zfsUnstable
- linuxPackages_lqx.zfsUnstable
- linuxPackages_zen.zfsUnstable
- minikube
- minishift
- nixopsUnstable
- perl530Packages.SysVirt
- perl532Packages.SysVirt
- python38Packages.guestfs
- python38Packages.libvirt
- python38Packages.whois
- python39Packages.guestfs
- python39Packages.libvirt
- python39Packages.whois
- sanoid
- smartmontools
- terraform-full
- terraform-providers.libvirt
- tlp
- vagrant
- virt-manager
- virt-top
- virt-viewer
- zfs (zfsStable)
- zfsUnstable
- zfstools
