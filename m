From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: 1.8.1 -> 1.10.6; unbreak
Date: Mon, 15 May 2023 07:07:50 +0000
Message-ID: <231806.c1547303300@nixpkgs.nixlore.dev>
In-Reply-To: <231806@nixpkgs.nixlore.dev>
References: <231806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231806#issuecomment-1547303300
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 231806` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.chipsec
- linuxKernel.packages.hardkernel_4_14.chipsec.dist
- linuxPackages_hardkernel_latest.chipsec
- linuxPackages_hardkernel_latest.chipsec.dist

  6 packages failed to build:

- linuxPackages_4_14_hardened.chipsec (linuxKernel.packages.linux_4_14_hardened.chipsec)
- linuxPackages_4_14_hardened.chipsec.dist (linuxKernel.packages.linux_4_14_hardened.chipsec.dist)
- linuxPackages_4_19_hardened.chipsec (linuxKernel.packages.linux_4_19_hardened.chipsec)
- linuxPackages_4_19_hardened.chipsec.dist (linuxKernel.packages.linux_4_19_hardened.chipsec.dist)
- linuxPackages_5_4_hardened.chipsec (linuxKernel.packages.linux_5_4_hardened.chipsec)
- linuxPackages_5_4_hardened.chipsec.dist (linuxKernel.packages.linux_5_4_hardened.chipsec.dist)

  38 packages built:

- chipsec
- chipsec.dist
- linuxKernel.packages.linux_4_14.chipsec
- linuxKernel.packages.linux_4_14.chipsec.dist
- linuxKernel.packages.linux_4_19.chipsec
- linuxKernel.packages.linux_4_19.chipsec.dist
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_10.chipsec.dist
- linuxPackages_5_10_hardened.chipsec (linuxKernel.packages.linux_5_10_hardened.chipsec)
- linuxPackages_5_10_hardened.chipsec.dist (linuxKernel.packages.linux_5_10_hardened.chipsec.dist)
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.chipsec.dist
- linuxPackages_5_15_hardened.chipsec (linuxKernel.packages.linux_5_15_hardened.chipsec)
- linuxPackages_5_15_hardened.chipsec.dist (linuxKernel.packages.linux_5_15_hardened.chipsec.dist)
- linuxKernel.packages.linux_5_4.chipsec
- linuxKernel.packages.linux_5_4.chipsec.dist
- linuxPackages.chipsec (linuxKernel.packages.linux_6_1.chipsec)
- linuxPackages.chipsec.dist (linuxKernel.packages.linux_6_1.chipsec.dist)
- linuxPackages_hardened.chipsec (linuxPackages_6_1_hardened.chipsec)
- linuxPackages_hardened.chipsec.dist (linuxPackages_6_1_hardened.chipsec.dist)
- linuxKernel.packages.linux_6_2.chipsec
- linuxKernel.packages.linux_6_2.chipsec.dist
- linuxPackages_latest.chipsec (linuxKernel.packages.linux_6_3.chipsec)
- linuxPackages_latest.chipsec.dist (linuxKernel.packages.linux_6_3.chipsec.dist)
- linuxPackages_latest-libre.chipsec (linuxKernel.packages.linux_latest_libre.chipsec)
- linuxPackages_latest-libre.chipsec.dist (linuxKernel.packages.linux_latest_libre.chipsec.dist)
- linuxPackages-libre.chipsec (linuxKernel.packages.linux_libre.chipsec)
- linuxPackages-libre.chipsec.dist (linuxKernel.packages.linux_libre.chipsec.dist)
- linuxPackages_lqx.chipsec (linuxKernel.packages.linux_lqx.chipsec)
- linuxPackages_lqx.chipsec.dist (linuxKernel.packages.linux_lqx.chipsec.dist)
- linuxPackages_testing_bcachefs.chipsec (linuxKernel.packages.linux_testing_bcachefs.chipsec)
- linuxPackages_testing_bcachefs.chipsec.dist (linuxKernel.packages.linux_testing_bcachefs.chipsec.dist)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.chipsec.dist (linuxKernel.packages.linux_xanmod.chipsec.dist)
- linuxPackages_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec ,linuxPackages_xanmod_stable.chipsec)
- linuxPackages_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_latest.chipsec.dist ,linuxPackages_xanmod_stable.chipsec.dist)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec.dist (linuxKernel.packages.linux_zen.chipsec.dist)
