From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: moved to linux-kernels.nix
Date: Sat, 16 Dec 2023 03:30:30 +0000
Message-ID: <232136.r1785115734@nixpkgs.nixlore.dev>
In-Reply-To: <232136@nixpkgs.nixlore.dev>
References: <232136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232136#pullrequestreview-1785115734
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 232136` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.gasket
- linuxKernel.packages.linux_4_19_hardened.gasket
- linuxKernel.packages.linux_5_10.gasket
- linuxKernel.packages.linux_5_10_hardened.gasket
- linuxKernel.packages.linux_5_4.gasket
- linuxKernel.packages.linux_5_4_hardened.gasket
- linuxPackages_4_19_hardened.gasket
- linuxPackages_5_10_hardened.gasket
- linuxPackages_5_4_hardened.gasket

  1 package failed to build:

- linuxPackages_testing_bcachefs.gasket (linuxKernel.packages.linux_testing_bcachefs.gasket)

  14 packages built:

- linuxKernel.packages.linux_5_15.gasket
- linuxPackages_5_15_hardened.gasket (linuxKernel.packages.linux_5_15_hardened.gasket)
- linuxPackages.gasket (linuxKernel.packages.linux_6_1.gasket)
- linuxPackages_hardened.gasket (linuxPackages_6_1_hardened.gasket)
- linuxKernel.packages.linux_6_5.gasket
- linuxPackages_6_5_hardened.gasket (linuxKernel.packages.linux_6_5_hardened.gasket)
- linuxPackages_latest.gasket (linuxKernel.packages.linux_6_6.gasket)
- linuxPackages_6_6_hardened.gasket (linuxKernel.packages.linux_6_6_hardened.gasket)
- linuxPackages_latest-libre.gasket (linuxKernel.packages.linux_latest_libre.gasket)
- linuxPackages-libre.gasket (linuxKernel.packages.linux_libre.gasket)
- linuxPackages_lqx.gasket (linuxKernel.packages.linux_lqx.gasket)
- linuxPackages_xanmod.gasket (linuxKernel.packages.linux_xanmod.gasket)
- linuxPackages_xanmod_latest.gasket (linuxKernel.packages.linux_xanmod_latest.gasket ,linuxPackages_xanmod_stable.gasket)
- linuxPackages_zen.gasket (linuxKernel.packages.linux_zen.gasket)

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
