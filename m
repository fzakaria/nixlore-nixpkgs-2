From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.stable: 455.45.01 -> 460.32.03
Date: Sat, 09 Jan 2021 02:18:51 +0000
Message-ID: <108795.c757079625@nixpkgs.nixlore.dev>
In-Reply-To: <108795@nixpkgs.nixlore.dev>
References: <108795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108795#issuecomment-757079625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108795` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11

  4 packages failed to build and are new build failures:

- linuxPackages-libre.nvidia_x11: log was empty
- python37Packages.cupy: log https://termbin.com/k2yv <https://termbin.com/k2yv>
- python38Packages.cupy: log https://termbin.com/o8ym <https://termbin.com/o8ym>
- python39Packages.cupy: log https://termbin.com/ylao <https://termbin.com/ylao>

27 packages built:

- bumblebee
- geekbench
- linuxPackages.nvidia_x11 (linuxPackages_5_4.nvidia_x11)
- linuxPackages_4_14.nvidia_x11
- linuxPackages_4_19.nvidia_x11
- linuxPackages_4_4.nvidia_x11
- linuxPackages_4_9.nvidia_x11
- linuxPackages_5_10.nvidia_x11 (linuxPackages_latest.nvidia_x11)
- linuxPackages_5_9.nvidia_x11
- linuxPackages_hardened.nvidia_x11
- linuxPackages_latest-libre.nvidia_x11
- linuxPackages_latest_hardened.nvidia_x11
- linuxPackages_latest_xen_dom0.nvidia_x11
- linuxPackages_latest_xen_dom0_hardened.nvidia_x11
- linuxPackages_lqx.nvidia_x11
- linuxPackages_testing_bcachefs.nvidia_x11
- linuxPackages_xen_dom0.nvidia_x11
- linuxPackages_xen_dom0_hardened.nvidia_x11
- linuxPackages_zen.nvidia_x11
- primus
- psensor
- python37Packages.TheanoWithCuda
- python37Packages.pytorch-bin
- python38Packages.TheanoWithCuda
- python38Packages.pytorch-bin
- python39Packages.TheanoWithCuda
- python39Packages.pytorch-bin
