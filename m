From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] spice-vdagent: 0.20.0 -> 0.21.0 && spice-protocol: 0.14.1 -> 0.14.3
Date: Tue, 20 Apr 2021 13:03:42 +0000
Message-ID: <119950.c823256576@nixpkgs.nixlore.dev>
In-Reply-To: <119950@nixpkgs.nixlore.dev>
References: <119950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119950#issuecomment-823256576
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119950` at cf7a7533 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- gnome3.gnome-boxes
- libguestfs
- libvmi
- python27Packages.guestfs
- python37Packages.guestfs
- python38Packages.guestfs
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- ...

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

  11 packages built successfully:

- qemu_kvm
- qemu_test
- remmina
- spice
- spice-gtk
- spice-protocol
- spice-vdagent
- virt-manager
- virt-viewer
- x11spice
- xorg.xf86videoqxl

--------

Result of `nixpkgs-review pr 119950` at cf7a7533 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- virt-manager-qt

  43 packages skipped due to time constraints:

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

  18 packages built successfully:

- gnome3.gnome-boxes
- libvmi
- looking-glass-client
- qemu_xen-light (qemu_xen_4_8-light)
- qubes-core-vchan-xen
- remmina
- spice
- spice-gtk
- spice-protocol
- spice-vdagent
- virt-manager
- virt-viewer
- x11spice
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_8-vanilla ,xen_4_8)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_8-slim ,xen_4_8-slim)
- xen_4_10-slim (xenPackages.xen_4_10-slim)
- xen_4_10 (xenPackages.xen_4_10-vanilla)
- xorg.xf86videoqxl
