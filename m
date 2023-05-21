From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xone: fix kernel 6.3 compatibility
Date: Sun, 21 May 2023 14:58:06 +0000
Message-ID: <233222.c1556200375@nixpkgs.nixlore.dev>
In-Reply-To: <233222@nixpkgs.nixlore.dev>
References: <233222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233222#issuecomment-1556200375
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 233222` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linuxPackages_5_4_hardened.xone (linuxKernel.packages.linux_5_4_hardened.xone)

  16 packages built:

- linuxKernel.packages.linux_5_10.xone
- linuxPackages_5_10_hardened.xone (linuxKernel.packages.linux_5_10_hardened.xone)
- linuxKernel.packages.linux_5_15.xone
- linuxPackages_5_15_hardened.xone (linuxKernel.packages.linux_5_15_hardened.xone)
- linuxKernel.packages.linux_5_4.xone
- linuxPackages.xone (linuxKernel.packages.linux_6_1.xone)
- linuxPackages_hardened.xone (linuxPackages_6_1_hardened.xone)
- linuxKernel.packages.linux_6_2.xone
- linuxPackages_latest.xone (linuxKernel.packages.linux_6_3.xone)
- linuxPackages_latest-libre.xone (linuxKernel.packages.linux_latest_libre.xone)
- linuxPackages-libre.xone (linuxKernel.packages.linux_libre.xone)
- linuxPackages_lqx.xone (linuxKernel.packages.linux_lqx.xone)
- linuxPackages_testing_bcachefs.xone (linuxKernel.packages.linux_testing_bcachefs.xone)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)
- linuxPackages_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_latest.xone ,linuxPackages_xanmod_stable.xone)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
