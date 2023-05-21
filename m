From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl88xxau-aircrack: 35308f -> unstable-02-05-2023; fix build on kernel 6.3
Date: Sun, 21 May 2023 15:08:41 +0000
Message-ID: <233211.c1556203056@nixpkgs.nixlore.dev>
In-Reply-To: <233211@nixpkgs.nixlore.dev>
References: <233211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233211#issuecomment-1556203056
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233211` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl88xxau-aircrack
- linuxPackages_hardkernel_latest.rtl88xxau-aircrack

  1 package failed to build:

- linuxPackages_5_4_hardened.rtl88xxau-aircrack (linuxKernel.packages.linux_5_4_hardened.rtl88xxau-aircrack)

  20 packages built:

- linuxKernel.packages.linux_4_14.rtl88xxau-aircrack
- linuxPackages_4_14_hardened.rtl88xxau-aircrack (linuxKernel.packages.linux_4_14_hardened.rtl88xxau-aircrack)
- linuxKernel.packages.linux_4_19.rtl88xxau-aircrack
- linuxPackages_4_19_hardened.rtl88xxau-aircrack (linuxKernel.packages.linux_4_19_hardened.rtl88xxau-aircrack)
- linuxKernel.packages.linux_5_10.rtl88xxau-aircrack
- linuxPackages_5_10_hardened.rtl88xxau-aircrack (linuxKernel.packages.linux_5_10_hardened.rtl88xxau-aircrack)
- linuxKernel.packages.linux_5_15.rtl88xxau-aircrack
- linuxPackages_5_15_hardened.rtl88xxau-aircrack (linuxKernel.packages.linux_5_15_hardened.rtl88xxau-aircrack)
- linuxKernel.packages.linux_5_4.rtl88xxau-aircrack
- linuxPackages.rtl88xxau-aircrack (linuxKernel.packages.linux_6_1.rtl88xxau-aircrack)
- linuxPackages_hardened.rtl88xxau-aircrack (linuxPackages_6_1_hardened.rtl88xxau-aircrack)
- linuxKernel.packages.linux_6_2.rtl88xxau-aircrack
- linuxPackages_latest.rtl88xxau-aircrack (linuxKernel.packages.linux_6_3.rtl88xxau-aircrack)
- linuxPackages_latest-libre.rtl88xxau-aircrack (linuxKernel.packages.linux_latest_libre.rtl88xxau-aircrack)
- linuxPackages-libre.rtl88xxau-aircrack (linuxKernel.packages.linux_libre.rtl88xxau-aircrack)
- linuxPackages_lqx.rtl88xxau-aircrack (linuxKernel.packages.linux_lqx.rtl88xxau-aircrack)
- linuxPackages_testing_bcachefs.rtl88xxau-aircrack (linuxKernel.packages.linux_testing_bcachefs.rtl88xxau-aircrack)
- linuxPackages_xanmod.rtl88xxau-aircrack (linuxKernel.packages.linux_xanmod.rtl88xxau-aircrack)
- linuxPackages_xanmod_latest.rtl88xxau-aircrack (linuxKernel.packages.linux_xanmod_latest.rtl88xxau-aircrack ,linuxPackages_xanmod_stable.rtl88xxau-aircrack)
- linuxPackages_zen.rtl88xxau-aircrack (linuxKernel.packages.linux_zen.rtl88xxau-aircrack)
