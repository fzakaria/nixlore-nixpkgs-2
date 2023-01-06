From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidia_x11_production: 525.60.11 -> 525.78.01
Date: Fri, 06 Jan 2023 12:45:11 +0000
Message-ID: <209262.c1373577803@nixpkgs.nixlore.dev>
In-Reply-To: <209262@nixpkgs.nixlore.dev>
References: <209262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209262#issuecomment-1373577803
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 209262` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta_open
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_production
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_production_open
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_stable_open
- linuxPackages_hardkernel_latest.nvidia_x11
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_beta_open
- linuxPackages_hardkernel_latest.nvidia_x11_production
- linuxPackages_hardkernel_latest.nvidia_x11_production_open
- linuxPackages_hardkernel_latest.nvidia_x11_stable_open

  6 packages failed to build:

- linuxPackages_hardened.nvidia_x11 (linuxPackages_5_15_hardened.nvidia_x11 ,linuxPackages_hardened.nvidia_x11_beta ,linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_5_15_hardened.nvidia_x11_beta_open ,linuxPackages_hardened.nvidia_x11_production_open ,linuxPackages_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_0.nvidia_x11 (linuxKernel.packages.linux_6_0.nvidia_x11_beta ,linuxKernel.packages.linux_6_0.nvidia_x11_production)
- linuxKernel.packages.linux_6_0.nvidia_x11_beta_open (linuxKernel.packages.linux_6_0.nvidia_x11_production_open ,linuxKernel.packages.linux_6_0.nvidia_x11_stable_open)
- linuxPackages_testing_bcachefs.nvidia_x11 (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11 ,linuxPackages_testing_bcachefs.nvidia_x11_beta ,linuxPackages_testing_bcachefs.nvidia_x11_production)
- linuxPackages_testing_bcachefs.nvidia_x11_beta_open (linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open ,linuxPackages_testing_bcachefs.nvidia_x11_production_open ,linuxPackages_testing_bcachefs.nvidia_x11_stable_open)

  46 packages built:

- bottles
- bottles-unwrapped
- bumblebee
- geekbench (geekbench5)
- geekbench4
- gl-gsync-demo
- gwe
- heroic
- linuxKernel.packages.linux_4_14.nvidia_x11 (linuxKernel.packages.linux_4_14.nvidia_x11_beta ,linuxKernel.packages.linux_4_14.nvidia_x11_production)
- linuxKernel.packages.linux_4_14.nvidia_x11_beta_open (linuxKernel.packages.linux_4_14.nvidia_x11_production_open ,linuxKernel.packages.linux_4_14.nvidia_x11_stable_open)
- linuxPackages_4_14_hardened.nvidia_x11 (linuxKernel.packages.linux_4_14_hardened.nvidia_x11 ,linuxPackages_4_14_hardened.nvidia_x11_beta ,linuxPackages_4_14_hardened.nvidia_x11_production)
- linuxPackages_4_14_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta_open ,linuxPackages_4_14_hardened.nvidia_x11_production_open ,linuxPackages_4_14_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_4_19.nvidia_x11 (linuxKernel.packages.linux_4_19.nvidia_x11_beta ,linuxKernel.packages.linux_4_19.nvidia_x11_production)
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19.nvidia_x11_production_open ,linuxKernel.packages.linux_4_19.nvidia_x11_stable_open)
- linuxPackages_4_19_hardened.nvidia_x11 (linuxKernel.packages.linux_4_19_hardened.nvidia_x11 ,linuxPackages_4_19_hardened.nvidia_x11_beta ,linuxPackages_4_19_hardened.nvidia_x11_production)
- linuxPackages_4_19_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open ,linuxPackages_4_19_hardened.nvidia_x11_production_open ,linuxPackages_4_19_hardened.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_10.nvidia_x11 (linuxKernel.packages.linux_5_10.nvidia_x11_beta ,linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10.nvidia_x11_production_open ,linuxKernel.packages.linux_5_10.nvidia_x11_stable_open)
- linuxPackages_5_10_hardened.nvidia_x11 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11 ,linuxPackages_5_10_hardened.nvidia_x11_beta ,linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open ,linuxPackages_5_10_hardened.nvidia_x11_production_open ,linuxPackages_5_10_hardened.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_5_15.nvidia_x11 ,linuxPackages.nvidia_x11_beta ,linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_beta_open ,linuxPackages.nvidia_x11_production_open ,linuxPackages.nvidia_x11_stable_open)
- linuxKernel.packages.linux_5_4.nvidia_x11 (linuxKernel.packages.linux_5_4.nvidia_x11_beta ,linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4.nvidia_x11_production_open ,linuxKernel.packages.linux_5_4.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_0_hardened.nvidia_x11 (linuxKernel.packages.linux_6_0_hardened.nvidia_x11_beta ,linuxKernel.packages.linux_6_0_hardened.nvidia_x11_production)
- linuxKernel.packages.linux_6_0_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_6_0_hardened.nvidia_x11_production_open ,linuxKernel.packages.linux_6_0_hardened.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11 ,linuxPackages_latest.nvidia_x11_beta ,linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_6_1.nvidia_x11_beta_open ,linuxPackages_latest.nvidia_x11_production_open ,linuxPackages_latest.nvidia_x11_stable_open)
- linuxPackages_latest-libre.nvidia_x11 (linuxKernel.packages.linux_latest_libre.nvidia_x11 ,linuxPackages_latest-libre.nvidia_x11_beta ,linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open ,linuxPackages_latest-libre.nvidia_x11_production_open ,linuxPackages_latest-libre.nvidia_x11_stable_open)
- linuxPackages-libre.nvidia_x11 (linuxKernel.packages.linux_libre.nvidia_x11 ,linuxPackages-libre.nvidia_x11_beta ,linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open ,linuxPackages-libre.nvidia_x11_production_open ,linuxPackages-libre.nvidia_x11_stable_open)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11 ,linuxPackages_lqx.nvidia_x11_beta ,linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open ,linuxPackages_lqx.nvidia_x11_production_open ,linuxPackages_lqx.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11 ,linuxPackages_xanmod.nvidia_x11_beta ,linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open ,linuxPackages_xanmod.nvidia_x11_production_open ,linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11 ,linuxPackages_xanmod_latest.nvidia_x11_beta ,linuxPackages_xanmod_latest.nvidia_x11_production ,linuxPackages_xanmod_stable.nvidia_x11 ,linuxPackages_xanmod_stable.nvidia_x11_beta ,linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open ,linuxPackages_xanmod_latest.nvidia_x11_production_open ,linuxPackages_xanmod_latest.nvidia_x11_stable_open ,linuxPackages_xanmod_stable.nvidia_x11_beta_open ,linuxPackages_xanmod_stable.nvidia_x11_production_open ,linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11 (linuxKernel.packages.linux_zen.nvidia_x11 ,linuxPackages_zen.nvidia_x11_beta ,linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open ,linuxPackages_zen.nvidia_x11_production_open ,linuxPackages_zen.nvidia_x11_stable_open)
- mangohud
- monitor
- nvfancontrol
- primus
- psensor
- xpraWithNvenc

**EDIT**: I wonder what happened with `linuxKernel.packages.linux_6_0.nvidia_x11_production`, but I've got no logs from nixpkgs-review (so probably an issue with the kernel itself), I'll try again later.
