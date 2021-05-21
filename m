From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix darwin build
Date: Fri, 21 May 2021 08:59:41 +0000
Message-ID: <123872.c845800467@nixpkgs.nixlore.dev>
In-Reply-To: <123872@nixpkgs.nixlore.dev>
References: <123872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123872#issuecomment-845800467
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123872` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- multibootusb
- python38Packages.guestfs
- python39Packages.guestfs
- qemu_full
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  1 package failed to build:

- out-of-tree

  6 packages built:

- cot (python38Packages.cot)
- python39Packages.cot
- qemu
- qemu-utils
- qemu_kvm
- qemu_test
