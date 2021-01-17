From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: libiscsi support
Date: Sun, 17 Jan 2021 18:14:04 +0000
Message-ID: <95274.c761855309@nixpkgs.nixlore.dev>
In-Reply-To: <95274@nixpkgs.nixlore.dev>
References: <95274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95274#issuecomment-761855309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 95274` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

1 package blacklisted:

- tests.nixos-functions.nixosTest-test

  14 packages failed to build and are new build failures:

- aqemu: log https://termbin.com/8ga2 <https://termbin.com/8ga2>
- linuxPackages-libre.virtualbox: log was empty
- linuxPackages_5_10.virtualbox: log https://termbin.com/mkq3 <https://termbin.com/mkq3>
- (linuxPackages_latest.virtualbox): log was empty
- linuxPackages_latest-libre.virtualbox: log https://termbin.com/kbi2 <https://termbin.com/kbi2>
- linuxPackages_latest_hardened.virtualbox: log https://termbin.com/254a <https://termbin.com/254a>
- linuxPackages_latest_xen_dom0.virtualbox: log https://termbin.com/t7vz <https://termbin.com/t7vz>
- linuxPackages_latest_xen_dom0_hardened.virtualbox: log https://termbin.com/oe5f <https://termbin.com/oe5f>
- linuxPackages_lqx.virtualbox: log https://termbin.com/p8jb <https://termbin.com/p8jb>
- linuxPackages_zen.virtualbox: log https://termbin.com/11s2 <https://termbin.com/11s2>
- qemu_xen: log was empty
- (qemu_xen_4_10): log was empty
- qemu_xen-light: log was empty
- (qemu_xen_4_10-light): log was empty

34 packages built:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- libiscsi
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
