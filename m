From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] unpin various packages to jdk8
Date: Sat, 26 Nov 2022 14:46:32 +0000
Message-ID: <203071.c1328058996@nixpkgs.nixlore.dev>
In-Reply-To: <203071@nixpkgs.nixlore.dev>
References: <203071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203071#issuecomment-1328058996
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 203071` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nco

  35 packages built:

- abcl
- antlr
- antlr2
- antlr3
- antlr3_4
- collectd
- cvc4
- cvc5
- echidna
- i2p
- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14_hardened.virtualbox
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_6_0.virtualbox
- linuxKernel.packages.linux_6_0_hardened.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_zen.virtualbox
- mercury
- notmuch-bower
- solc
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack

`nco` fails due to it's dependency `netcdfcxx4` already failing on master.
