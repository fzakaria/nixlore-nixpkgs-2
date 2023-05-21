From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8821au: unstable-2022-12-22 -> unstable-2023-03-22; fix build on kernel 6.3
Date: Sun, 21 May 2023 15:09:26 +0000
Message-ID: <233200.c1556203260@nixpkgs.nixlore.dev>
In-Reply-To: <233200@nixpkgs.nixlore.dev>
References: <233200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233200#issuecomment-1556203260
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233200` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8821au
- linuxPackages_hardkernel_latest.rtl8821au

  1 package failed to build:

- linuxPackages_5_4_hardened.rtl8821au (linuxKernel.packages.linux_5_4_hardened.rtl8821au)

  20 packages built:

- linuxKernel.packages.linux_4_14.rtl8821au
- linuxPackages_4_14_hardened.rtl8821au (linuxKernel.packages.linux_4_14_hardened.rtl8821au)
- linuxKernel.packages.linux_4_19.rtl8821au
- linuxPackages_4_19_hardened.rtl8821au (linuxKernel.packages.linux_4_19_hardened.rtl8821au)
- linuxKernel.packages.linux_5_10.rtl8821au
- linuxPackages_5_10_hardened.rtl8821au (linuxKernel.packages.linux_5_10_hardened.rtl8821au)
- linuxKernel.packages.linux_5_15.rtl8821au
- linuxPackages_5_15_hardened.rtl8821au (linuxKernel.packages.linux_5_15_hardened.rtl8821au)
- linuxKernel.packages.linux_5_4.rtl8821au
- linuxPackages.rtl8821au (linuxKernel.packages.linux_6_1.rtl8821au)
- linuxPackages_hardened.rtl8821au (linuxPackages_6_1_hardened.rtl8821au)
- linuxKernel.packages.linux_6_2.rtl8821au
- linuxPackages_latest.rtl8821au (linuxKernel.packages.linux_6_3.rtl8821au)
- linuxPackages_latest-libre.rtl8821au (linuxKernel.packages.linux_latest_libre.rtl8821au)
- linuxPackages-libre.rtl8821au (linuxKernel.packages.linux_libre.rtl8821au)
- linuxPackages_lqx.rtl8821au (linuxKernel.packages.linux_lqx.rtl8821au)
- linuxPackages_testing_bcachefs.rtl8821au (linuxKernel.packages.linux_testing_bcachefs.rtl8821au)
- linuxPackages_xanmod.rtl8821au (linuxKernel.packages.linux_xanmod.rtl8821au)
- linuxPackages_xanmod_latest.rtl8821au (linuxKernel.packages.linux_xanmod_latest.rtl8821au ,linuxPackages_xanmod_stable.rtl8821au)
- linuxPackages_zen.rtl8821au (linuxKernel.packages.linux_zen.rtl8821au)
