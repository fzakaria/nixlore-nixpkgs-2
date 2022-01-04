From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpica-tools: 20210930 -> 20211217
Date: Tue, 04 Jan 2022 12:06:20 +0000
Message-ID: <152498.r843491872@nixpkgs.nixlore.dev>
In-Reply-To: <152498@nixpkgs.nixlore.dev>
References: <152498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152498#pullrequestreview-843491872
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 152498` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox

  1 package failed to build:

- virtualbox

  37 packages built:

- OVMF
- OVMFFull
- acpica-tools
- acpidump-all
- collectd
- collectd-data
- coreboot-utils
- fwts
- libvmi
- linuxKernel.packages.linux_4_14.virtualbox
- linuxPackages_4_14_hardened.virtualbox (linuxKernel.packages.linux_4_14_hardened.virtualbox)
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox (linuxKernel.packages.linux_4_19_hardened.virtualbox)
- linuxKernel.packages.linux_4_4.virtualbox
- linuxKernel.packages.linux_4_9.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_5_15.virtualbox ,linuxPackages_latest.virtualbox)
- linuxPackages_hardened.virtualbox (linuxPackages_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox (linuxKernel.packages.linux_5_4_hardened.virtualbox)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox ,linuxPackages_latest-libre.virtualbox)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_testing_bcachefs.virtualbox (linuxKernel.packages.linux_testing_bcachefs.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- qemu_xen (qemu_xen_4_10)
- qemu_xen-light (qemu_xen_4_10-light)
- qubes-core-vchan-xen
- quickemu
- seabios
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- xen (xenPackages.xen-vanilla ,xenPackages.xen_4_10-vanilla ,xen_4_10)
- xen-light (xenPackages.xen-light ,xenPackages.xen_4_10-light ,xen_4_10-light)
- xen-slim (xenPackages.xen-slim ,xenPackages.xen_4_10-slim ,xen_4_10-slim)

---
virtualbox only failed the 1st time because I ran out of disk space.

I launched another
`nixpkgs-review pr 152498 -p acpica-tools -p virtualbox`

Result of `nixpkgs-review pr 152498` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- acpica-tools
- virtualbox

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
