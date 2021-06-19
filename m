From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-20.09] spice: 0.14.2 -> 0.15.0
Date: Sat, 19 Jun 2021 14:21:29 +0000
Message-ID: <127445.c864412702@nixpkgs.nixlore.dev>
In-Reply-To: <127445@nixpkgs.nixlore.dev>
References: <127445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127445#issuecomment-864412702
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127445` at a3d41b40 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- libguestfs
- python27Packages.guestfs
- python37Packages.guestfs
- python38Packages.guestfs
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qemu_xen_4_8
- qemu_xen_4_8-light
- vagrant

  11 packages skipped due to time constraints:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- multibootusb
- out-of-tree
- python37Packages.cot
- qemu
- qemu-utils
- ...

  4 packages built successfully:

- qemu_kvm
- qemu_test
- spice
- x11spice

--------

Result of `nixpkgs-review pr 127445` at a3d41b40 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  38 packages skipped due to time constraints:

- alpine-make-vm-image
- aqemu
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- linuxPackages-libre.virtualbox
- linuxPackages.virtualbox (linuxPackages_5_4.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- ...

  8 packages built successfully:

- qemu_kvm
- qemu_test
- qemu_xen (qemu_xen_4_8)
- qemu_xen-light (qemu_xen_4_8-light)
- qemu_xen_4_10
- qemu_xen_4_10-light
- spice
- x11spice
