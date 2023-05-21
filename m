From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcci-driver: fix kernel 6.2 and 6.3 compatibility
Date: Sun, 21 May 2023 15:08:22 +0000
Message-ID: <233219.c1556202987@nixpkgs.nixlore.dev>
In-Reply-To: <233219@nixpkgs.nixlore.dev>
References: <233219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233219#issuecomment-1556202987
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233219` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.ddcci-driver
- linuxPackages_hardkernel_latest.ddcci-driver

  7 packages failed to build:

- linuxKernel.packages.linux_4_14.ddcci-driver
- linuxPackages_4_14_hardened.ddcci-driver (linuxKernel.packages.linux_4_14_hardened.ddcci-driver)
- linuxKernel.packages.linux_4_19.ddcci-driver
- linuxPackages_4_19_hardened.ddcci-driver (linuxKernel.packages.linux_4_19_hardened.ddcci-driver)
- linuxPackages_5_4_hardened.ddcci-driver (linuxKernel.packages.linux_5_4_hardened.ddcci-driver)
- linuxKernel.packages.linux_6_2.ddcci-driver
- linuxPackages_lqx.ddcci-driver (linuxKernel.packages.linux_lqx.ddcci-driver)

  14 packages built:

- linuxKernel.packages.linux_5_10.ddcci-driver
- linuxPackages_5_10_hardened.ddcci-driver (linuxKernel.packages.linux_5_10_hardened.ddcci-driver)
- linuxKernel.packages.linux_5_15.ddcci-driver
- linuxPackages_5_15_hardened.ddcci-driver (linuxKernel.packages.linux_5_15_hardened.ddcci-driver)
- linuxKernel.packages.linux_5_4.ddcci-driver
- linuxPackages.ddcci-driver (linuxKernel.packages.linux_6_1.ddcci-driver)
- linuxPackages_hardened.ddcci-driver (linuxPackages_6_1_hardened.ddcci-driver)
- linuxPackages_latest.ddcci-driver (linuxKernel.packages.linux_6_3.ddcci-driver)
- linuxPackages_latest-libre.ddcci-driver (linuxKernel.packages.linux_latest_libre.ddcci-driver)
- linuxPackages-libre.ddcci-driver (linuxKernel.packages.linux_libre.ddcci-driver)
- linuxPackages_testing_bcachefs.ddcci-driver (linuxKernel.packages.linux_testing_bcachefs.ddcci-driver)
- linuxPackages_xanmod.ddcci-driver (linuxKernel.packages.linux_xanmod.ddcci-driver)
- linuxPackages_xanmod_latest.ddcci-driver (linuxKernel.packages.linux_xanmod_latest.ddcci-driver ,linuxPackages_xanmod_stable.ddcci-driver)
- linuxPackages_zen.ddcci-driver (linuxKernel.packages.linux_zen.ddcci-driver)
