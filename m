From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8814au: unstable-2022-11-09 -> unstable-2023-03-21; fix build on kernel 6.3
Date: Sun, 21 May 2023 15:09:48 +0000
Message-ID: <233196.c1556203334@nixpkgs.nixlore.dev>
In-Reply-To: <233196@nixpkgs.nixlore.dev>
References: <233196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233196#issuecomment-1556203334
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233196` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8814au
- linuxPackages_hardkernel_latest.rtl8814au

  1 package failed to build:

- linuxPackages_5_4_hardened.rtl8814au (linuxKernel.packages.linux_5_4_hardened.rtl8814au)

  20 packages built:

- linuxKernel.packages.linux_4_14.rtl8814au
- linuxPackages_4_14_hardened.rtl8814au (linuxKernel.packages.linux_4_14_hardened.rtl8814au)
- linuxKernel.packages.linux_4_19.rtl8814au
- linuxPackages_4_19_hardened.rtl8814au (linuxKernel.packages.linux_4_19_hardened.rtl8814au)
- linuxKernel.packages.linux_5_10.rtl8814au
- linuxPackages_5_10_hardened.rtl8814au (linuxKernel.packages.linux_5_10_hardened.rtl8814au)
- linuxKernel.packages.linux_5_15.rtl8814au
- linuxPackages_5_15_hardened.rtl8814au (linuxKernel.packages.linux_5_15_hardened.rtl8814au)
- linuxKernel.packages.linux_5_4.rtl8814au
- linuxPackages.rtl8814au (linuxKernel.packages.linux_6_1.rtl8814au)
- linuxPackages_hardened.rtl8814au (linuxPackages_6_1_hardened.rtl8814au)
- linuxKernel.packages.linux_6_2.rtl8814au
- linuxPackages_latest.rtl8814au (linuxKernel.packages.linux_6_3.rtl8814au)
- linuxPackages_latest-libre.rtl8814au (linuxKernel.packages.linux_latest_libre.rtl8814au)
- linuxPackages-libre.rtl8814au (linuxKernel.packages.linux_libre.rtl8814au)
- linuxPackages_lqx.rtl8814au (linuxKernel.packages.linux_lqx.rtl8814au)
- linuxPackages_testing_bcachefs.rtl8814au (linuxKernel.packages.linux_testing_bcachefs.rtl8814au)
- linuxPackages_xanmod.rtl8814au (linuxKernel.packages.linux_xanmod.rtl8814au)
- linuxPackages_xanmod_latest.rtl8814au (linuxKernel.packages.linux_xanmod_latest.rtl8814au ,linuxPackages_xanmod_stable.rtl8814au)
- linuxPackages_zen.rtl8814au (linuxKernel.packages.linux_zen.rtl8814au)
