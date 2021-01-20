From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Wed, 20 Jan 2021 10:01:37 +0000
Message-ID: <106988.c763487757@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-763487757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 106988` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  2 packages failed to build and already failed to build on hydra master:

- aqemu: log https://termbin.com/oruc <https://termbin.com/oruc>
- qemu_xen: log was empty

  12 packages failed to build and are new build failures:

- linuxPackages-libre.virtualbox: log was empty
- linuxPackages_5_10.virtualbox: log https://termbin.com/g4il <https://termbin.com/g4il>
- (linuxPackages_latest.virtualbox): log was empty
- linuxPackages_latest-libre.virtualbox: log https://termbin.com/mlxc <https://termbin.com/mlxc>
- linuxPackages_latest_hardened.virtualbox: log https://termbin.com/3ldb <https://termbin.com/3ldb>
- linuxPackages_latest_xen_dom0.virtualbox: log https://termbin.com/2lnm <https://termbin.com/2lnm>
- linuxPackages_latest_xen_dom0_hardened.virtualbox: log https://termbin.com/8s5c <https://termbin.com/8s5c>
- linuxPackages_lqx.virtualbox: log https://termbin.com/2v9d <https://termbin.com/2v9d>
- linuxPackages_zen.virtualbox: log https://termbin.com/z1aw6 <https://termbin.com/z1aw6>
- (qemu_xen_4_10): log was empty
- qemu_xen-light: log was empty
- (qemu_xen_4_10-light): log was empty

33 packages built:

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
- linuxPackages_5_9.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_testing_bcachefs.virtualbox
- linuxPackages_xen_dom0.virtualbox
- linuxPackages_xen_dom0_hardened.virtualbox
- multibootusb
- open-watcom-bin
- out-of-tree
- python37Packages.cot
- python37Packages.guestfs
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- qemu-utils
- qemu_kvm
- qemu_test
- qtemu
- vagrant
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

virtualboxHeadless:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'PSHCLFORMATDATA' doesn't match anything in file 'src/VBox/HostServices/SharedClipboard/VBoxSharedClipboardSvc-x11-stubs.cpp'
```
Please check the offending substituteInPlace for typos or changes in source.
