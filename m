From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptodev: fix build on kernel 6.3
Date: Fri, 19 May 2023 18:07:22 +0000
Message-ID: <232863.c1555046718@nixpkgs.nixlore.dev>
In-Reply-To: <232863@nixpkgs.nixlore.dev>
References: <232863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232863#issuecomment-1555046718
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232863` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linuxKernel.packages.linux_5_4_hardened.cryptodev

  20 packages built:

- cryptodev
- linuxKernel.packages.linux_4_14.cryptodev
- linuxKernel.packages.linux_4_14_hardened.cryptodev
- linuxKernel.packages.linux_4_19.cryptodev
- linuxKernel.packages.linux_4_19_hardened.cryptodev
- linuxKernel.packages.linux_5_10.cryptodev
- linuxKernel.packages.linux_5_10_hardened.cryptodev
- linuxKernel.packages.linux_5_15.cryptodev
- linuxKernel.packages.linux_5_15_hardened.cryptodev
- linuxKernel.packages.linux_5_4.cryptodev
- linuxKernel.packages.linux_hardened.cryptodev (linuxKernel.packages.linux_6_1_hardened.cryptodev)
- linuxKernel.packages.linux_6_2.cryptodev
- linuxKernel.packages.linux_6_3.cryptodev
- linuxKernel.packages.linux_latest_libre.cryptodev
- linuxKernel.packages.linux_libre.cryptodev
- linuxKernel.packages.linux_lqx.cryptodev
- linuxKernel.packages.linux_testing_bcachefs.cryptodev
- linuxKernel.packages.linux_xanmod.cryptodev
- linuxKernel.packages.linux_xanmod_latest.cryptodev (linuxKernel.packages.linux_xanmod_stable.cryptodev)
- linuxKernel.packages.linux_zen.cryptodev
