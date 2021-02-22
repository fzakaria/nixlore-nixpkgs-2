From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] linuxPackages.nvidia_x11: fix sporadic kmalloc crash
Date: Mon, 22 Feb 2021 19:20:24 +0000
Message-ID: <113975.c783611644@nixpkgs.nixlore.dev>
In-Reply-To: <113975@nixpkgs.nixlore.dev>
References: <113975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113975#issuecomment-783611644
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113975` [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.nvidia_x11
- linuxPackages_hardkernel_4_14.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta

  6 packages failed to build:

- linuxPackages_5_10.nvidia_x11 (linuxPackages_5_10.nvidia_x11_beta ,linuxPackages_latest.nvidia_x11 ,linuxPackages_latest.nvidia_x11_beta)
- linuxPackages_latest-libre.nvidia_x11 (linuxPackages_latest-libre.nvidia_x11_beta)
- linuxPackages_latest_hardened.nvidia_x11 (linuxPackages_latest_hardened.nvidia_x11_beta)
- linuxPackages_latest_xen_dom0.nvidia_x11 (linuxPackages_latest_xen_dom0.nvidia_x11_beta)
- linuxPackages_latest_xen_dom0_hardened.nvidia_x11 (linuxPackages_latest_xen_dom0_hardened.nvidia_x11_beta)
- python27Packages.cupy

  21 packages built:

- bumblebee
- geekbench
- linuxPackages-libre.nvidia_x11 (linuxPackages-libre.nvidia_x11_beta)
- linuxPackages.nvidia_x11 (linuxPackages.nvidia_x11_beta ,linuxPackages_5_4.nvidia_x11 ,linuxPackages_5_4.nvidia_x11_beta)
- linuxPackages_4_14.nvidia_x11 (linuxPackages_4_14.nvidia_x11_beta)
- linuxPackages_4_19.nvidia_x11 (linuxPackages_4_19.nvidia_x11_beta)
- linuxPackages_4_4.nvidia_x11 (linuxPackages_4_4.nvidia_x11_beta)
- linuxPackages_4_9.nvidia_x11 (linuxPackages_4_9.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_hardened.nvidia_x11_beta)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxPackages_testing_bcachefs.nvidia_x11_beta)
- linuxPackages_xen_dom0.nvidia_x11 (linuxPackages_xen_dom0.nvidia_x11_beta)
- linuxPackages_xen_dom0_hardened.nvidia_x11 (linuxPackages_xen_dom0_hardened.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11 (linuxPackages_zen.nvidia_x11_beta)
- python27Packages.TheanoWithCuda
- python37Packages.TheanoWithCuda
- python37Packages.cupy
- python37Packages.pytorch-bin
- python37Packages.tensorflowWithCuda
- python38Packages.TheanoWithCuda
- python38Packages.cupy
- python38Packages.pytorch-bin
