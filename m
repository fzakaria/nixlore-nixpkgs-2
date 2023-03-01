From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 525.89.02 -> 530.30.02
Date: Wed, 01 Mar 2023 01:13:28 +0000
Message-ID: <218876.c1449168282@nixpkgs.nixlore.dev>
In-Reply-To: <218876@nixpkgs.nixlore.dev>
References: <218876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218876#issuecomment-1449168282
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218876` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  62 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta_open
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy340
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy390
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_legacy470
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_production
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_production
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_2.nvidia_x11_legacy340
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy340
- linuxKernel.packages.linux_libre.nvidia_x11_legacy340
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy340
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy340
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340
- linuxPackages-libre.nvidia_x11_legacy340
- linuxPackages.nvidia_x11_legacy340
- linuxPackages_5_10_hardened.nvidia_x11_legacy340
- linuxPackages_5_15_hardened.nvidia_x11_legacy340
- linuxPackages_5_4_hardened.nvidia_x11
- linuxPackages_5_4_hardened.nvidia_x11_beta
- linuxPackages_5_4_hardened.nvidia_x11_beta_open
- linuxPackages_5_4_hardened.nvidia_x11_legacy340
- linuxPackages_5_4_hardened.nvidia_x11_legacy390
- linuxPackages_5_4_hardened.nvidia_x11_legacy470
- linuxPackages_5_4_hardened.nvidia_x11_production
- linuxPackages_5_4_hardened.nvidia_x11_vulkan_beta
- linuxPackages_6_1_hardened.nvidia_x11_legacy340
- linuxPackages_hardened.nvidia_x11_legacy340
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_beta_open
- linuxPackages_hardkernel_latest.nvidia_x11_legacy340
- linuxPackages_hardkernel_latest.nvidia_x11_legacy390
- linuxPackages_hardkernel_latest.nvidia_x11_legacy470
- linuxPackages_hardkernel_latest.nvidia_x11_production
- linuxPackages_hardkernel_latest.nvidia_x11_vulkan_beta
- linuxPackages_latest-libre.nvidia_x11_legacy340
- linuxPackages_latest.nvidia_x11_legacy340
- linuxPackages_lqx.nvidia_x11_legacy340
- linuxPackages_testing_bcachefs.nvidia_x11_legacy340
- linuxPackages_xanmod.nvidia_x11_legacy340
- linuxPackages_xanmod_latest.nvidia_x11_legacy340
- linuxPackages_xanmod_stable.nvidia_x11_legacy340
- linuxPackages_zen.nvidia_x11_legacy340

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  13 packages failed to build:

- linuxKernel.packages.linux_4_14.nvidia_x11_beta
- linuxPackages_4_14_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_4_19.nvidia_x11_beta
- linuxPackages_4_19_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta
- linuxPackages_5_10_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta
- linuxPackages_latest.nvidia_x11_legacy390 (linuxKernel.packages.linux_6_2.nvidia_x11_legacy390)
- linuxPackages_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_6_2.nvidia_x11_legacy470)
- linuxPackages_latest-libre.nvidia_x11_legacy390 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390)
- linuxPackages_latest-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470)
- linuxPackages_zen.nvidia_x11_legacy390 (linuxKernel.packages.linux_zen.nvidia_x11_legacy390)
- linuxPackages_zen.nvidia_x11_legacy470 (linuxKernel.packages.linux_zen.nvidia_x11_legacy470)

  112 packages built:

- bumblebee
- geekbench (geekbench5)
- geekbench4
- gwe
- linuxKernel.packages.linux_4_14.nvidia_x11 (linuxKernel.packages.linux_4_14.nvidia_x11_production)
- linuxKernel.packages.linux_4_14.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_14.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_14.nvidia_x11_vulkan_beta
- linuxPackages_4_14_hardened.nvidia_x11 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11 ,linuxPackages_4_14_hardened.nvidia_x11_production)
- linuxPackages_4_14_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta_open)
- linuxPackages_4_14_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy340)
- linuxPackages_4_14_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy390)
- linuxPackages_4_14_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_legacy470)
- linuxPackages_4_14_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_4_19.nvidia_x11 (linuxKernel.packages.linux_4_19.nvidia_x11_production)
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_19.nvidia_x11_vulkan_beta
- linuxPackages_4_19_hardened.nvidia_x11 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11 ,linuxPackages_4_19_hardened.nvidia_x11_production)
- linuxPackages_4_19_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open)
- linuxPackages_4_19_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy340)
- linuxPackages_4_19_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390)
- linuxPackages_4_19_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470)
- linuxPackages_4_19_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11 ,linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open)
- linuxPackages_5_10_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390)
- linuxPackages_5_10_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470)
- linuxPackages_5_10_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_vulkan_beta)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11 ,linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11_beta (linuxKernel.packages.linux_5_15.nvidia_x11_beta)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_beta_open)
- linuxPackages.nvidia_x11_legacy390 (linuxKernel.packages.linux_5_15.nvidia_x11_legacy390)
- linuxPackages.nvidia_x11_legacy470 (linuxKernel.packages.linux_5_15.nvidia_x11_legacy470)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta)
- linuxPackages_hardened.nvidia_x11 (linuxPackages_5_15_hardened.nvidia_x11 ,linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11_beta (linuxPackages_5_15_hardened.nvidia_x11_beta)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_5_15_hardened.nvidia_x11_beta_open)
- linuxPackages_hardened.nvidia_x11_legacy390 (linuxPackages_5_15_hardened.nvidia_x11_legacy390)
- linuxPackages_hardened.nvidia_x11_legacy470 (linuxPackages_5_15_hardened.nvidia_x11_legacy470)
- linuxPackages_hardened.nvidia_x11_vulkan_beta (linuxPackages_5_15_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11_production)
- linuxKernel.packages.linux_6_1.nvidia_x11_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxPackages_6_1_hardened.nvidia_x11 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11 ,linuxPackages_6_1_hardened.nvidia_x11_production)
- linuxPackages_6_1_hardened.nvidia_x11_beta (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta)
- linuxPackages_6_1_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_beta_open)
- linuxPackages_6_1_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy390)
- linuxPackages_6_1_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy470)
- linuxPackages_6_1_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_vulkan_beta)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_2.nvidia_x11 ,linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11_beta (linuxKernel.packages.linux_6_2.nvidia_x11_beta)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_2.nvidia_x11_beta_open)
- linuxPackages_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_2.nvidia_x11_vulkan_beta)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11 ,linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open)
- linuxPackages_latest-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_vulkan_beta)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11 ,linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11_beta (linuxKernel.packages.linux_libre.nvidia_x11_beta)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open)
- linuxPackages-libre.nvidia_x11_legacy390 (linuxKernel.packages.linux_libre.nvidia_x11_legacy390)
- linuxPackages-libre.nvidia_x11_legacy470 (linuxKernel.packages.linux_libre.nvidia_x11_legacy470)
- linuxPackages-libre.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_libre.nvidia_x11_vulkan_beta)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11 ,linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11_beta (linuxKernel.packages.linux_lqx.nvidia_x11_beta)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open)
- linuxPackages_lqx.nvidia_x11_legacy390 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy390)
- linuxPackages_lqx.nvidia_x11_legacy470 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy470)
- linuxPackages_lqx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11 ,linuxPackages_testing_bcachefs.nvidia_x11_production)
- linuxPackages_testing_bcachefs.nvidia_x11_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta)
- linuxPackages_testing_bcachefs.nvidia_x11_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy390 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy390)
- linuxPackages_testing_bcachefs.nvidia_x11_legacy470 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy470)
- linuxPackages_testing_bcachefs.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11 ,linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_beta)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open)
- linuxPackages_xanmod.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390)
- linuxPackages_xanmod.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11 ,linuxPackages_xanmod_latest.nvidia_x11_production ,linuxPackages_xanmod_stable.nvidia_x11 ,linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta ,linuxPackages_xanmod_stable.nvidia_x11_beta)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open ,linuxPackages_xanmod_stable.nvidia_x11_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390 ,linuxPackages_xanmod_stable.nvidia_x11_legacy390)
- linuxPackages_xanmod_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470 ,linuxPackages_xanmod_stable.nvidia_x11_legacy470)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta ,linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11 ,linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- primus
- xpraWithNvenc
