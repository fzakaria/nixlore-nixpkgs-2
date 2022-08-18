From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Thu, 18 Aug 2022 10:07:46 +0000
Message-ID: <186834.c1219301820@nixpkgs.nixlore.dev>
In-Reply-To: <186834@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#issuecomment-1219301820
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186834` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_beta_open
- linuxKernel.packages.hardkernel_4_14.nvidia_x11_production
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_beta_open
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_production
- linuxPackages_hardkernel_latest.nvidia_x11_beta
- linuxPackages_hardkernel_latest.nvidia_x11_beta_open
- linuxPackages_hardkernel_latest.nvidia_x11_production
- linuxPackages_testing_bcachefs.nvidia_x11_beta
- linuxPackages_testing_bcachefs.nvidia_x11_beta_open
- linuxPackages_testing_bcachefs.nvidia_x11_production

  4 packages failed to build:

- linuxPackages_5_4_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta ,linuxPackages_5_4_hardened.nvidia_x11_production)
- linuxPackages_5_4_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_4_hardened.nvidia_x11_beta_open)
- linuxPackages_latest-libre.nvidia_x11_beta (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta ,linuxPackages_latest-libre.nvidia_x11_production)
- linuxPackages_latest-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_beta_open)

  38 packages built:

- linuxKernel.packages.linux_4_14.nvidia_x11_beta (linuxKernel.packages.linux_4_14.nvidia_x11_production)
- linuxKernel.packages.linux_4_14.nvidia_x11_beta_open
- linuxPackages_4_14_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta ,linuxPackages_4_14_hardened.nvidia_x11_production)
- linuxPackages_4_14_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_14_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_4_19.nvidia_x11_beta (linuxKernel.packages.linux_4_19.nvidia_x11_production)
- linuxKernel.packages.linux_4_19.nvidia_x11_beta_open
- linuxPackages_4_19_hardened.nvidia_x11_beta (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta ,linuxPackages_4_19_hardened.nvidia_x11_production)
- linuxPackages_4_19_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_4_19_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_4_9.nvidia_x11_beta (linuxKernel.packages.linux_4_9.nvidia_x11_production)
- linuxKernel.packages.linux_4_9.nvidia_x11_beta_open
- linuxKernel.packages.linux_5_10.nvidia_x11_beta (linuxKernel.packages.linux_5_10.nvidia_x11_production)
- linuxKernel.packages.linux_5_10.nvidia_x11_beta_open
- linuxPackages_5_10_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta ,linuxPackages_5_10_hardened.nvidia_x11_production)
- linuxPackages_5_10_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_beta_open)
- linuxPackages.nvidia_x11_beta (linuxKernel.packages.linux_5_15.nvidia_x11_beta ,linuxPackages.nvidia_x11_production)
- linuxPackages.nvidia_x11_beta_open (linuxKernel.packages.linux_5_15.nvidia_x11_beta_open)
- linuxPackages_hardened.nvidia_x11_beta (linuxPackages_5_15_hardened.nvidia_x11_beta ,linuxPackages_hardened.nvidia_x11_production)
- linuxPackages_hardened.nvidia_x11_beta_open (linuxPackages_5_15_hardened.nvidia_x11_beta_open)
- linuxKernel.packages.linux_5_18.nvidia_x11_beta (linuxKernel.packages.linux_5_18.nvidia_x11_production)
- linuxKernel.packages.linux_5_18.nvidia_x11_beta_open
- linuxPackages_5_18_hardened.nvidia_x11_beta (linuxKernel.packages.linux_5_18_hardened.nvidia_x11_beta ,linuxPackages_5_18_hardened.nvidia_x11_production)
- linuxPackages_5_18_hardened.nvidia_x11_beta_open (linuxKernel.packages.linux_5_18_hardened.nvidia_x11_beta_open)
- linuxPackages_latest.nvidia_x11_beta (linuxKernel.packages.linux_5_19.nvidia_x11_beta ,linuxPackages_latest.nvidia_x11_production)
- linuxPackages_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_5_19.nvidia_x11_beta_open)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta (linuxKernel.packages.linux_5_4.nvidia_x11_production)
- linuxKernel.packages.linux_5_4.nvidia_x11_beta_open
- linuxPackages-libre.nvidia_x11_beta (linuxKernel.packages.linux_libre.nvidia_x11_beta ,linuxPackages-libre.nvidia_x11_production)
- linuxPackages-libre.nvidia_x11_beta_open (linuxKernel.packages.linux_libre.nvidia_x11_beta_open)
- linuxPackages_lqx.nvidia_x11_beta (linuxKernel.packages.linux_lqx.nvidia_x11_beta ,linuxPackages_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open)
- linuxPackages_xanmod.nvidia_x11_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_beta ,linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta ,linuxPackages_xanmod_latest.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open)
- linuxPackages_xanmod_tt.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_tt.nvidia_x11_beta ,linuxPackages_xanmod_tt.nvidia_x11_production)
- linuxPackages_xanmod_tt.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_tt.nvidia_x11_beta_open)
- linuxPackages_zen.nvidia_x11_beta (linuxKernel.packages.linux_zen.nvidia_x11_beta ,linuxPackages_zen.nvidia_x11_production)
- linuxPackages_zen.nvidia_x11_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_beta_open)
