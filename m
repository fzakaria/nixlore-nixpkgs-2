From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 12 May 2022 18:22:34 +0000
Message-ID: <172660.c1125294856@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1125294856
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 172660` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  51 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta_open
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy340
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy390
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy470
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_17.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_17.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy340
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_libre.nvidia_x11_legacy340
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy340
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390
- linuxPackages-libre.nvidia_x11_legacy340
- linuxPackages.nvidia_x11_legacy340
- linuxPackages_5_10_hardened.nvidia_x11_legacy340
- linuxPackages_5_15_hardened.nvidia_x11_legacy340
- linuxPackages_hardened.nvidia_x11_legacy340
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_beta_open
- linuxPackages_hardkernel_latest.nvidia_x11_legacy340
- linuxPackages_hardkernel_latest.nvidia_x11_legacy390
- linuxPackages_hardkernel_latest.nvidia_x11_legacy470
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta
- linuxPackages_latest-libre.nvidia_x11_legacy340
- linuxPackages_latest-libre.nvidia_x11_legacy390
- linuxPackages_latest.nvidia_x11_legacy340
- linuxPackages_latest.nvidia_x11_legacy390
- linuxPackages_lqx.nvidia_x11_legacy340
- linuxPackages_testing_bcachefs.nvidia_x11_legacy340
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390
- linuxPackages_xanmod.nvidia_x11_legacy340
- linuxPackages_xanmod_latest.nvidia_x11_legacy340
- linuxPackages_xanmod_latest.nvidia_x11_legacy390
- linuxPackages_zen.nvidia_x11_legacy340
- linuxPackages_zen.nvidia_x11_legacy390

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  6 packages failed to build:

- linuxPackages_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_17.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_vulkan_beta
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)

  121 packages built:

- bumblebee
- geekbench (geekbench5)
- geekbench4
- gwe
- linuxKernel.packages.linux_4_14.nvidia_x11
- linuxKernel.packages.linux_4_14.nvidia_x11_beta
- linuxKernel.packages.linux_4_14.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta
- linuxPackages_4_14_hardened.nvidia_x11 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11)
- linuxPackages_4_14_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta)
- linuxPackages_4_14_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta_open)
- linuxPackages_4_14_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy340)
- linuxPackages_4_14_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy390)
- linuxPackages_4_14_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy470)
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_4_19.nvidia_x11
- linuxKernel.packages.linux_4_19.nvidia_x11_beta
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta
- linuxPackages_4_19_hardened.nvidia_x11 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11)
- linuxPackages_4_19_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta)
- linuxPackages_4_19_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open)
- linuxPackages_4_19_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy340)
- linuxPackages_4_19_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390)
- linuxPackages_4_19_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470)
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_4_9.nvidia_x11
- linuxKernel.packages.linux_4_9.nvidia_x11_beta
- linuxKernel.packages.linux_4_9.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_9.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_9.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11
- linuxKernel.packages.linux_5_10.nvidia_x11_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11)
- linuxPackages_5_10_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open)
- linuxPackages_5_10_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390)
- linuxPackages_5_10_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11)
- linuxPackages.nvidia_x11_beta (linuxKernel.packages.linux_5_15.nvidia_x11_beta)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_beta_open)
- linuxPackages.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_15.nvidia_x11_legacy390)
- linuxPackages.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_15.nvidia_x11_legacy470)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_5_15_hardened.nvidia_x11)
- linuxPackages_hardened.nvidia_x11_beta (linuxPackages_5_15_hardened.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_5_15_hardened.nvidia_x11_beta_open)
- linuxPackages_hardened.nvidia_x11_legacy390 (linuxPackages_5_15_hardened.nvidia_x11_legacy390)
- linuxPackages_hardened.nvidia_x11_legacy470 (linuxPackages_5_15_hardened.nvidia_x11_legacy470)
- linuxPackages_hardened.nvidia_x11_vulkan_beta (linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_5_17.nvidia_x11)
- linuxPackages_latest.nvidia_x11_beta (linuxKernel.packages.linux_5_17.nvidia_x11_beta)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_5_17.nvidia_x11_beta_open)
- linuxPackages_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_17.nvidia_x11_legacy470)
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_17_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4.nvidia_x11
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxPackages_5_4_hardened.nvidia_x11 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11)
- linuxPackages_5_4_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta)
- linuxPackages_5_4_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open)
- linuxPackages_5_4_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy340)
- linuxPackages_5_4_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390)
- linuxPackages_5_4_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470)
- linuxPackages_5_4_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11)
- linuxPackages_latest-libre.nvidia_x11_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open)
- linuxPackages_latest-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11)
- linuxPackages-libre.nvidia_x11_beta (linuxKernel.packages.linux_libre.nvidia_x11_beta)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open)
- linuxPackages-libre.nvidia_x11_legacy390 (linuxKernel.packages.linux_libre.nvidia_x11_legacy390)
- linuxPackages-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_libre.nvidia_x11_legacy470)
- linuxPackages-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11)
- linuxPackages_lqx.nvidia_x11_beta (linuxKernel.packages.linux_lqx.nvidia_x11_beta)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open)
- linuxPackages_lqx.nvidia_x11_legacy390 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy390)
- linuxPackages_lqx.nvidia_x11_legacy470 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy470)
- linuxPackages_lqx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11)
- linuxPackages_testing_bcachefs.nvidia_x11_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11)
- linuxPackages_xanmod.nvidia_x11_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_beta)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open)
- linuxPackages_xanmod.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390)
- linuxPackages_xanmod.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11)
- linuxPackages_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11)
- linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open)
- linuxPackages_zen.nvidia_x11_legacy470 (linuxKernel.packages.linux_zen.nvidia_x11_legacy470)
- primus
- xpraWithNvenc
