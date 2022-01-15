From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] linuxPackages.nvidia_x11_beta: 495.29.05 -> 510.39.01
Date: Sat, 15 Jan 2022 01:28:07 +0000
Message-ID: <155035.r853491150@nixpkgs.nixlore.dev>
In-Reply-To: <155035@nixpkgs.nixlore.dev>
References: <155035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155035#pullrequestreview-853491150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 155035 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_beta    19 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_beta
- linuxPackages_4_14_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_4_19.nvidia_x11_beta
- linuxPackages_4_19_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_4_4.nvidia_x11_beta
- linuxKernel.packages.linux_4_9.nvidia_x11_beta
- linuxPackages.nvidia_x11_beta (linuxKernel.packages.linux_5_10.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11_beta (linuxPackages_5_10_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_5_15.nvidia_x11_beta
- linuxPackages_5_15_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta)
- linuxPackages_latest.nvidia_x11_beta (linuxKernel.packages.linux_5_16.nvidia_x11_beta)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxPackages_5_4_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta)
- linuxPackages_latest-libre.nvidia_x11_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta)
- linuxPackages-libre.nvidia_x11_beta (linuxKernel.packages.linux_libre.nvidia_x11_beta)
- linuxPackages_lqx.nvidia_x11_beta (linuxKernel.packages.linux_lqx.nvidia_x11_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta)
- linuxPackages_xanmod.nvidia_x11_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta)

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
