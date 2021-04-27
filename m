From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] qemu: 5.1.0 -> 5.2.0
Date: Tue, 27 Apr 2021 22:08:12 +0000
Message-ID: <120935.c827968217@nixpkgs.nixlore.dev>
In-Reply-To: <120935@nixpkgs.nixlore.dev>
References: <120935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120935#issuecomment-827968217
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120935` at 1e17a38a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  39 packages skipped due to time constraints:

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

  5 packages built successfully:

- qemu_kvm
- qemu_xen (qemu_xen_4_8)
- qemu_xen-light (qemu_xen_4_8-light)
- qemu_xen_4_10
- qemu_xen_4_10-light

--------

Result of `nixpkgs-review pr 120935` at 1e17a38a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
- ...

  10 packages skipped due to time constraints:

- aqemu
- cloud-init
- cloud-utils
- cot (python38Packages.cot)
- multibootusb
- out-of-tree
- python37Packages.cot
- qemu_kvm
- qemu_test
- qtemu

  3 packages built successfully:

- alpine-make-vm-image
- qemu
- qemu-utils
