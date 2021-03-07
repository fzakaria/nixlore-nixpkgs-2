From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: re-enable stack protection
Date: Sun, 07 Mar 2021 11:40:07 +0000
Message-ID: <112881.c792263144@nixpkgs.nixlore.dev>
In-Reply-To: <112881@nixpkgs.nixlore.dev>
References: <112881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112881#issuecomment-792263144
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112881` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- aqemu
- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

  1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  2 packages failed to build:

- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)

  40 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- linuxPackages.virtualbox (linuxPackages_5_4.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- linuxPackages_5_10.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest.virtualbox
- linuxPackages_latest_hardened.virtualbox
- linuxPackages_latest_xen_dom0.virtualbox
- linuxPackages_latest_xen_dom0_hardened.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xen_dom0.virtualbox
- linuxPackages_xen_dom0_hardened.virtualbox
- linuxPackages_zen.virtualbox
- open-watcom-bin
- out-of-tree
- python37Packages.cot
- python37Packages.guestfs
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_full
- qemu_kvm
- qemu_test
- qtemu
- solo5
- vagrant
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
