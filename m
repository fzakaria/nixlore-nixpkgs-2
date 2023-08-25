From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.0.4 -> 8.1.0
Date: Fri, 25 Aug 2023 13:40:43 +0000
Message-ID: <251154.c1693380065@nixpkgs.nixlore.dev>
In-Reply-To: <251154@nixpkgs.nixlore.dev>
References: <251154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251154#issuecomment-1693380065
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: `nix-build --attr pkgs.qemu` seems to build fine on aarch64-darwin, though.

Result of `nixpkgs-review pr 251154` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- alpine-make-vm-image
- cloud-init
- cloud-init.dist
- collectd
- diffoscope
- diffoscope.dist
- diffoscope.man
- perl536Packages.SysVirt
- perl536Packages.SysVirt.devdoc
- perl538Packages.SysVirt
- perl538Packages.SysVirt.devdoc
- qemu_full
- qemu_xen
- qemu_xen-light
- qemu_xen_4_15
- qemu_xen_4_15-light
- rubyPackages_2_7.ruby-libvirt
- virt-manager-qt
- zpool-auto-expand-partitions

  33 packages failed to build:

- appvm
- cloud-utils
- cloud-utils.guest
- colima
- cot (python310Packages.cot)
- cot.dist (python310Packages.cot.dist)
- darwin.linux-builder
- docker-machine-kvm
- libvirt
- libvirt-glib
- libvirt-glib.dev
- libvirt-glib.devdoc
- lima
- mgmt
- nixops_unstable
- out-of-tree
- python310Packages.libvirt
- python310Packages.libvirt.dist
- python311Packages.cot
- python311Packages.cot.dist
- python311Packages.libvirt
- python311Packages.libvirt.dist
- qemu
- qemu-utils
- qemu_kvm
- qemu_test
- rubyPackages.ruby-libvirt (rubyPackages_3_1.ruby-libvirt)
- rubyPackages_3_0.ruby-libvirt
- rubyPackages_3_2.ruby-libvirt
- rubyPackages_3_3.ruby-libvirt
- virt-manager
- virt-manager.dist
- virt-viewer
