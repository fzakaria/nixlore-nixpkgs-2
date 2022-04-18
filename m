From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2021.4 -> 2022.0
Date: Mon, 18 Apr 2022 12:02:38 +0000
Message-ID: <169124.c1101346097@nixpkgs.nixlore.dev>
In-Reply-To: <169124@nixpkgs.nixlore.dev>
References: <169124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169124#issuecomment-1101346097
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169124` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.batman_adv
- linuxPackages_hardkernel_latest.batman_adv

  3 packages failed to build:

- linuxPackages_4_14_hardened.batman_adv (linuxKernel.packages.linux_4_14_hardened.batman_adv)
- linuxPackages_4_19_hardened.batman_adv (linuxKernel.packages.linux_4_19_hardened.batman_adv)
- linuxPackages_5_4_hardened.batman_adv (linuxKernel.packages.linux_5_4_hardened.batman_adv)

  18 packages built:

- alfred
- batctl
- linuxKernel.packages.linux_4_14.batman_adv
- linuxKernel.packages.linux_4_19.batman_adv
- linuxKernel.packages.linux_4_9.batman_adv
- linuxKernel.packages.linux_5_10.batman_adv
- linuxPackages_5_10_hardened.batman_adv (linuxKernel.packages.linux_5_10_hardened.batman_adv)
- linuxPackages.batman_adv (linuxKernel.packages.linux_5_15.batman_adv)
- linuxPackages_hardened.batman_adv (linuxPackages_5_15_hardened.batman_adv)
- linuxKernel.packages.linux_5_16.batman_adv
- linuxPackages_latest.batman_adv (linuxKernel.packages.linux_5_17.batman_adv)
- linuxKernel.packages.linux_5_4.batman_adv
- linuxPackages_latest-libre.batman_adv (linuxKernel.packages.linux_latest_libre.batman_adv)
- linuxPackages-libre.batman_adv (linuxKernel.packages.linux_libre.batman_adv)
- linuxPackages_lqx.batman_adv (linuxKernel.packages.linux_lqx.batman_adv)
- linuxPackages_testing_bcachefs.batman_adv (linuxKernel.packages.linux_testing_bcachefs.batman_adv)
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
