From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: unstable-2022-06-01 -> unstable-2023-01-01
Date: Thu, 02 Feb 2023 21:11:25 +0000
Message-ID: <214256.c1414378229@nixpkgs.nixlore.dev>
In-Reply-To: <214256@nixpkgs.nixlore.dev>
References: <214256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214256#issuecomment-1414378229
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214256` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linuxKernel.packages.linux_testing_bcachefs.rtl8821ce

  17 packages built:

- linuxKernel.packages.linux_4_14.rtl8821ce
- linuxKernel.packages.linux_4_14_hardened.rtl8821ce
- linuxKernel.packages.linux_4_19.rtl8821ce
- linuxKernel.packages.linux_4_19_hardened.rtl8821ce
- linuxKernel.packages.linux_5_10.rtl8821ce
- linuxKernel.packages.linux_5_10_hardened.rtl8821ce
- linuxKernel.packages.linux_5_15.rtl8821ce
- linuxKernel.packages.linux_hardened.rtl8821ce (linuxKernel.packages.linux_5_15_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxKernel.packages.linux_6_1.rtl8821ce
- linuxKernel.packages.linux_6_1_hardened.rtl8821ce
- linuxKernel.packages.linux_latest_libre.rtl8821ce
- linuxKernel.packages.linux_libre.rtl8821ce
- linuxKernel.packages.linux_lqx.rtl8821ce
- linuxKernel.packages.linux_xanmod.rtl8821ce
- linuxKernel.packages.linux_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_stable.rtl8821ce)
- linuxKernel.packages.linux_zen.rtl8821ce

* `linux_testing_bcachefs` is broken in master. Unrelated to this PR. (Won't mark it broken because it is not this package that is breaking it!)
