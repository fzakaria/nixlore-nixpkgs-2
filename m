From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8812au: unstable-2022-08-22 -> unstable-2023-01-17
Date: Thu, 02 Feb 2023 20:58:10 +0000
Message-ID: <214254.c1414363286@nixpkgs.nixlore.dev>
In-Reply-To: <214254@nixpkgs.nixlore.dev>
References: <214254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214254#issuecomment-1414363286
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214254` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linuxKernel.packages.linux_testing_bcachefs.rtl8812au

  17 packages built:

- linuxKernel.packages.linux_4_14.rtl8812au
- linuxKernel.packages.linux_4_14_hardened.rtl8812au
- linuxKernel.packages.linux_4_19.rtl8812au
- linuxKernel.packages.linux_4_19_hardened.rtl8812au
- linuxKernel.packages.linux_5_10.rtl8812au
- linuxKernel.packages.linux_5_10_hardened.rtl8812au
- linuxKernel.packages.linux_5_15.rtl8812au
- linuxKernel.packages.linux_hardened.rtl8812au (linuxKernel.packages.linux_5_15_hardened.rtl8812au)
- linuxKernel.packages.linux_5_4.rtl8812au
- linuxKernel.packages.linux_6_1.rtl8812au
- linuxKernel.packages.linux_6_1_hardened.rtl8812au
- linuxKernel.packages.linux_latest_libre.rtl8812au
- linuxKernel.packages.linux_libre.rtl8812au
- linuxKernel.packages.linux_lqx.rtl8812au
- linuxKernel.packages.linux_xanmod.rtl8812au
- linuxKernel.packages.linux_xanmod_latest.rtl8812au (linuxKernel.packages.linux_xanmod_stable.rtl8812au)
- linuxKernel.packages.linux_zen.rtl8812au

* `linux_testing_bcachefs` is broken at master. Unrelated to this PR.
