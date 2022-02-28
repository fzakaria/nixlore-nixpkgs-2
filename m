From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: backport 9p-darwin to v6.2.0
Date: Mon, 28 Feb 2022 17:59:20 +0000
Message-ID: <162243.c1054517494@nixpkgs.nixlore.dev>
In-Reply-To: <162243@nixpkgs.nixlore.dev>
References: <162243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162243#issuecomment-1054517494
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 162243` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- alpine-make-vm-image
- cloud-init
- cloud-utils
- multibootusb
- python310Packages.guestfs
- python39Packages.guestfs
- qemu_full
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  1 package failed to build:

- python310Packages.cot

  8 packages built:

- colima
- cot (python39Packages.cot)
- lima
- out-of-tree
- qemu
- qemu-utils
- qemu_kvm
- qemu_test
