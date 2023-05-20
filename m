From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8812au: unstable-2023-01-17 -> unstable-2023-05-11; fix build on kernel 6.3
Date: Sat, 20 May 2023 15:52:51 +0000
Message-ID: <232900.c1555940357@nixpkgs.nixlore.dev>
In-Reply-To: <232900@nixpkgs.nixlore.dev>
References: <232900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232900#issuecomment-1555940357
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232900` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8812au
- linuxPackages_hardkernel_latest.rtl8812au

  1 package failed to build:

- linuxPackages_5_4_hardened.rtl8812au (linuxKernel.packages.linux_5_4_hardened.rtl8812au)

  20 packages built:

- linuxKernel.packages.linux_4_14.rtl8812au
- linuxPackages_4_14_hardened.rtl8812au (linuxKernel.packages.linux_4_14_hardened.rtl8812au)
- linuxKernel.packages.linux_4_19.rtl8812au
- linuxPackages_4_19_hardened.rtl8812au (linuxKernel.packages.linux_4_19_hardened.rtl8812au)
- linuxKernel.packages.linux_5_10.rtl8812au
- linuxPackages_5_10_hardened.rtl8812au (linuxKernel.packages.linux_5_10_hardened.rtl8812au)
- linuxKernel.packages.linux_5_15.rtl8812au
- linuxPackages_5_15_hardened.rtl8812au (linuxKernel.packages.linux_5_15_hardened.rtl8812au)
- linuxKernel.packages.linux_5_4.rtl8812au
- linuxPackages.rtl8812au (linuxKernel.packages.linux_6_1.rtl8812au)
- linuxPackages_hardened.rtl8812au (linuxPackages_6_1_hardened.rtl8812au)
- linuxKernel.packages.linux_6_2.rtl8812au
- linuxPackages_latest.rtl8812au (linuxKernel.packages.linux_6_3.rtl8812au)
- linuxPackages_latest-libre.rtl8812au (linuxKernel.packages.linux_latest_libre.rtl8812au)
- linuxPackages-libre.rtl8812au (linuxKernel.packages.linux_libre.rtl8812au)
- linuxPackages_lqx.rtl8812au (linuxKernel.packages.linux_lqx.rtl8812au)
- linuxPackages_testing_bcachefs.rtl8812au (linuxKernel.packages.linux_testing_bcachefs.rtl8812au)
- linuxPackages_xanmod.rtl8812au (linuxKernel.packages.linux_xanmod.rtl8812au)
- linuxPackages_xanmod_latest.rtl8812au (linuxKernel.packages.linux_xanmod_latest.rtl8812au ,linuxPackages_xanmod_stable.rtl8812au)
- linuxPackages_zen.rtl8812au (linuxKernel.packages.linux_zen.rtl8812au)
