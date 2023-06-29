From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] evdi: unstable-20221013 -> 1.13.1
Date: Thu, 29 Jun 2023 00:55:23 +0000
Message-ID: <240415.c1612286409@nixpkgs.nixlore.dev>
In-Reply-To: <240415@nixpkgs.nixlore.dev>
References: <240415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240415#issuecomment-1612286409
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 240415` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.evdi
- linuxKernel.packages.linux_4_14.evdi
- linuxKernel.packages.linux_4_14_hardened.evdi
- linuxKernel.packages.linux_4_19_hardened.evdi
- linuxKernel.packages.linux_5_4_hardened.evdi
- linuxPackages_4_14_hardened.evdi
- linuxPackages_4_19_hardened.evdi
- linuxPackages_5_4_hardened.evdi
- linuxPackages_hardkernel_latest.evdi

  2 packages failed to build:

- linuxKernel.packages.linux_4_19.evdi
- linuxKernel.packages.linux_5_4.evdi

  15 packages built:

- linuxKernel.packages.linux_5_10.evdi
- linuxPackages_5_10_hardened.evdi (linuxKernel.packages.linux_5_10_hardened.evdi)
- linuxKernel.packages.linux_5_15.evdi
- linuxPackages_5_15_hardened.evdi (linuxKernel.packages.linux_5_15_hardened.evdi)
- linuxPackages.evdi (linuxKernel.packages.linux_6_1.evdi)
- linuxPackages_hardened.evdi (linuxPackages_6_1_hardened.evdi)
- linuxKernel.packages.linux_6_3.evdi
- linuxPackages_latest.evdi (linuxKernel.packages.linux_6_4.evdi)
- linuxPackages_latest-libre.evdi (linuxKernel.packages.linux_latest_libre.evdi)
- linuxPackages-libre.evdi (linuxKernel.packages.linux_libre.evdi)
- linuxPackages_lqx.evdi (linuxKernel.packages.linux_lqx.evdi)
- linuxPackages_testing_bcachefs.evdi (linuxKernel.packages.linux_testing_bcachefs.evdi)
- linuxPackages_xanmod.evdi (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod_latest.evdi (linuxKernel.packages.linux_xanmod_latest.evdi ,linuxPackages_xanmod_stable.evdi)
- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)
