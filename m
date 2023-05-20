From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptodev: fix build on kernel 6.3
Date: Sat, 20 May 2023 15:55:05 +0000
Message-ID: <232863.c1555940769@nixpkgs.nixlore.dev>
In-Reply-To: <232863@nixpkgs.nixlore.dev>
References: <232863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232863#issuecomment-1555940769
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232863` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.cryptodev
- linuxPackages_hardkernel_latest.cryptodev

  1 package failed to build:

- linuxPackages_5_4_hardened.cryptodev (linuxKernel.packages.linux_5_4_hardened.cryptodev)

  20 packages built:

- cryptodev (linuxKernel.packages.linux_6_1.cryptodev ,linuxPackages.cryptodev)
- linuxKernel.packages.linux_4_14.cryptodev
- linuxPackages_4_14_hardened.cryptodev (linuxKernel.packages.linux_4_14_hardened.cryptodev)
- linuxKernel.packages.linux_4_19.cryptodev
- linuxPackages_4_19_hardened.cryptodev (linuxKernel.packages.linux_4_19_hardened.cryptodev)
- linuxKernel.packages.linux_5_10.cryptodev
- linuxPackages_5_10_hardened.cryptodev (linuxKernel.packages.linux_5_10_hardened.cryptodev)
- linuxKernel.packages.linux_5_15.cryptodev
- linuxPackages_5_15_hardened.cryptodev (linuxKernel.packages.linux_5_15_hardened.cryptodev)
- linuxKernel.packages.linux_5_4.cryptodev
- linuxPackages_hardened.cryptodev (linuxPackages_6_1_hardened.cryptodev)
- linuxKernel.packages.linux_6_2.cryptodev
- linuxPackages_latest.cryptodev (linuxKernel.packages.linux_6_3.cryptodev)
- linuxPackages_latest-libre.cryptodev (linuxKernel.packages.linux_latest_libre.cryptodev)
- linuxPackages-libre.cryptodev (linuxKernel.packages.linux_libre.cryptodev)
- linuxPackages_lqx.cryptodev (linuxKernel.packages.linux_lqx.cryptodev)
- linuxPackages_testing_bcachefs.cryptodev (linuxKernel.packages.linux_testing_bcachefs.cryptodev)
- linuxPackages_xanmod.cryptodev (linuxKernel.packages.linux_xanmod.cryptodev)
- linuxPackages_xanmod_latest.cryptodev (linuxKernel.packages.linux_xanmod_latest.cryptodev ,linuxPackages_xanmod_stable.cryptodev)
- linuxPackages_zen.cryptodev (linuxKernel.packages.linux_zen.cryptodev)
