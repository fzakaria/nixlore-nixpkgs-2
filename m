From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8723ds: unstable-2022-10-20 -> unstable-2022-12-01
Date: Thu, 02 Feb 2023 20:36:58 +0000
Message-ID: <214248.c1414342255@nixpkgs.nixlore.dev>
In-Reply-To: <214248@nixpkgs.nixlore.dev>
References: <214248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214248#issuecomment-1414342255
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214248` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linuxKernel.packages.linux_testing_bcachefs.rtl8723ds

  17 packages built:

- linuxKernel.packages.linux_4_14.rtl8723ds
- linuxKernel.packages.linux_4_14_hardened.rtl8723ds
- linuxKernel.packages.linux_4_19.rtl8723ds
- linuxKernel.packages.linux_4_19_hardened.rtl8723ds
- linuxKernel.packages.linux_5_10.rtl8723ds
- linuxKernel.packages.linux_5_10_hardened.rtl8723ds
- linuxKernel.packages.linux_5_15.rtl8723ds
- linuxKernel.packages.linux_hardened.rtl8723ds (linuxKernel.packages.linux_5_15_hardened.rtl8723ds)
- linuxKernel.packages.linux_5_4.rtl8723ds
- linuxKernel.packages.linux_6_1.rtl8723ds
- linuxKernel.packages.linux_6_1_hardened.rtl8723ds
- linuxKernel.packages.linux_latest_libre.rtl8723ds
- linuxKernel.packages.linux_libre.rtl8723ds
- linuxKernel.packages.linux_lqx.rtl8723ds
- linuxKernel.packages.linux_xanmod.rtl8723ds
- linuxKernel.packages.linux_xanmod_latest.rtl8723ds (linuxKernel.packages.linux_xanmod_stable.rtl8723ds)
- linuxKernel.packages.linux_zen.rtl8723ds

Note: `bcachefs` is broken at master. (It is not this PR causing it.)
