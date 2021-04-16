From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-protocol: 0.14.1 -> 0.14.3
Date: Fri, 16 Apr 2021 15:10:59 +0000
Message-ID: <119614.c821245511@nixpkgs.nixlore.dev>
In-Reply-To: <119614@nixpkgs.nixlore.dev>
References: <119614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119614#issuecomment-821245511
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119614` at 6e1f52f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- aqemu
- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_latest-libre.virtualbox
- multibootusb

  5 packages failed to build:

- libvmi <https://gist.github.com/f9b606e5c7954c01bd2b63bf5acb51c2>
- qemu_xen <https://gist.github.com/458133ee74aef802e85d98306d977674> (qemu_xen_4_10)
- qubes-core-vchan-xen <https://gist.github.com/686e023e880446877a4b2cedbcf7a8f8>
- xen <https://gist.github.com/ee8a6e42eb65d6269a33a1ad7ea0cc87> (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-slim <https://gist.github.com/4093aa29ac8c9f6665e095bee384e1a1> (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)

  39 packages skipped due to time constraints:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- linuxPackages.virtualbox (linuxPackages_5_10.virtualbox)
- linuxPackages_4_14.virtualbox
- linuxPackages_4_19.virtualbox
- linuxPackages_4_4.virtualbox
- linuxPackages_4_9.virtualbox
- ...

  12 packages built successfully:

- gnome3.gnome-boxes
- looking-glass-client
- remmina
- spice
- spice-gtk
- spice-protocol
- spice-vdagent
- virt-manager
- virt-manager-qt
- virt-viewer
- x11spice
- xorg.xf86videoqxl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119614` at 6e1f52f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- aqemu
- libvmi
- multibootusb
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qubes-core-vchan-xen

  15 packages skipped due to time constraints:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- libguestfs
- out-of-tree
- python38Packages.guestfs
- python39Packages.cot
- python39Packages.guestfs
- qemu
- ...

  12 packages built successfully:

- gnome3.gnome-boxes
- qemu_kvm
- remmina
- spice
- spice-gtk
- spice-protocol
- spice-vdagent
- virt-manager
- virt-manager-qt
- virt-viewer
- x11spice
- xorg.xf86videoqxl
