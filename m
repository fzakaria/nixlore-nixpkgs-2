From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: add GNU which to buildInputs
Date: Mon, 24 Jan 2022 00:33:01 +0000
Message-ID: <156203.c1019607830@nixpkgs.nixlore.dev>
In-Reply-To: <156203@nixpkgs.nixlore.dev>
References: <156203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156203#issuecomment-1019607830
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 156203` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy340
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy390
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy470
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_legacy340
- linuxPackages_hardkernel_latest.nvidia_x11_legacy390
- linuxPackages_hardkernel_latest.nvidia_x11_legacy470
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta

  19 packages failed to build:

- linuxPackages.nvidia_x11_legacy340 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy340)
- linuxPackages_hardened.nvidia_x11_legacy340 (linuxPackages_5_10_hardened.nvidia_x11_legacy340)
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxPackages_5_15_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy340)
- linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_latest.nvidia_x11_legacy340 (linuxKernel.packages.linux_5_16.nvidia_x11_legacy340)
- linuxPackages_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_16.nvidia_x11_vulkan_beta)
- linuxPackages_latest-libre.nvidia_x11_legacy340 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy340)
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta)
- linuxPackages-libre.nvidia_x11_legacy340 (linuxKernel.packages.linux_libre.nvidia_x11_legacy340)
- linuxPackages_lqx.nvidia_x11_legacy340 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy340)
- linuxPackages_lqx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy340 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.nvidia_x11_legacy340 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_legacy340 (linuxKernel.packages.linux_zen.nvidia_x11_legacy340)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)

  100 packages built:

- bumblebee
- geekbench
- gwe
- linuxKernel.packages.linux_4_14.nvidia_x11
- linuxKernel.packages.linux_4_14.nvidia_x11_beta
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta
- linuxPackages_4_14_hardened.nvidia_x11 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11)
- linuxPackages_4_14_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta)
- linuxPackages_4_14_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy340)
- linuxPackages_4_14_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy390)
- linuxPackages_4_14_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy470)
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_4_19.nvidia_x11
- linuxKernel.packages.linux_4_19.nvidia_x11_beta
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta
- linuxPackages_4_19_hardened.nvidia_x11 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11)
- linuxPackages_4_19_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta)
- linuxPackages_4_19_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy340)
- linuxPackages_4_19_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390)
- linuxPackages_4_19_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470)
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_4_4.nvidia_x11
- linuxKernel.packages.linux_4_4.nvidia_x11_beta
- linuxKernel.packages.linux_4_4.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_4.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_4_9.nvidia_x11
- linuxKernel.packages.linux_4_9.nvidia_x11_beta
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_9.nvidia_x11_vulkan_beta
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11)
- linuxPackages.nvidia_x11_beta (linuxKernel.packages.linux_5_10.nvidia_x11_beta)
- linuxPackages.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy390)
- linuxPackages.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_10.nvidia_x11_legacy470)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_5_10_hardened.nvidia_x11)
- linuxPackages_hardened.nvidia_x11_beta (linuxPackages_5_10_hardened.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11_legacy390 (linuxPackages_5_10_hardened.nvidia_x11_legacy390)
- linuxPackages_hardened.nvidia_x11_legacy470 (linuxPackages_5_10_hardened.nvidia_x11_legacy470)
- linuxPackages_hardened.nvidia_x11_vulkan_beta (linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_5_15.nvidia_x11
- linuxKernel.packages.linux_5_15.nvidia_x11_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470
- linuxPackages_5_15_hardened.nvidia_x11 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11)
- linuxPackages_5_15_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_beta)
- linuxPackages_5_15_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390)
- linuxPackages_5_15_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_5_16.nvidia_x11)
- linuxPackages_latest.nvidia_x11_beta (linuxKernel.packages.linux_5_16.nvidia_x11_beta)
- linuxPackages_latest.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_16.nvidia_x11_legacy390)
- linuxPackages_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_16.nvidia_x11_legacy470)
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxPackages_5_4_hardened.nvidia_x11 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11)
- linuxPackages_5_4_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta)
- linuxPackages_5_4_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy340)
- linuxPackages_5_4_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390)
- linuxPackages_5_4_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470)
- linuxPackages_5_4_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11)
- linuxPackages_latest-libre.nvidia_x11_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta)
- linuxPackages_latest-libre.nvidia_x11_legacy390 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390)
- linuxPackages_latest-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11)
- linuxPackages-libre.nvidia_x11_beta (linuxKernel.packages.linux_libre.nvidia_x11_beta)
- linuxPackages-libre.nvidia_x11_legacy390 (linuxKernel.packages.linux_libre.nvidia_x11_legacy390)
- linuxPackages-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_libre.nvidia_x11_legacy470)
- linuxPackages-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11)
- linuxPackages_lqx.nvidia_x11_beta (linuxKernel.packages.linux_lqx.nvidia_x11_beta)
- linuxPackages_lqx.nvidia_x11_legacy390 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy390)
- linuxPackages_lqx.nvidia_x11_legacy470 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy470)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11)
- linuxPackages_testing_bcachefs.nvidia_x11_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11)
- linuxPackages_xanmod.nvidia_x11_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_beta)
- linuxPackages_xanmod.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390)
- linuxPackages_xanmod.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11)
- linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11_legacy390 (linuxKernel.packages.linux_zen.nvidia_x11_legacy390)
- linuxPackages_zen.nvidia_x11_legacy470 (linuxKernel.packages.linux_zen.nvidia_x11_legacy470)
- primus
- xpraWithNvenc
