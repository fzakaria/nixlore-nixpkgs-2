From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8189fs: 2022-05-20 -> 2022-10-30
Date: Thu, 02 Feb 2023 19:08:35 +0000
Message-ID: <214224.c1414229639@nixpkgs.nixlore.dev>
In-Reply-To: <214224@nixpkgs.nixlore.dev>
References: <214224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214224#issuecomment-1414229639
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214224` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- linuxKernel.packages.linux_5_10.rtl8189fs
- linuxKernel.packages.linux_lqx.rtl8189fs
- linuxKernel.packages.linux_testing_bcachefs.rtl8189fs

  15 packages built:

- linuxKernel.packages.linux_4_14.rtl8189fs
- linuxKernel.packages.linux_4_14_hardened.rtl8189fs
- linuxKernel.packages.linux_4_19.rtl8189fs
- linuxKernel.packages.linux_4_19_hardened.rtl8189fs
- linuxKernel.packages.linux_5_10_hardened.rtl8189fs
- linuxKernel.packages.linux_5_15.rtl8189fs
- linuxKernel.packages.linux_hardened.rtl8189fs (linuxKernel.packages.linux_5_15_hardened.rtl8189fs)
- linuxKernel.packages.linux_5_4.rtl8189fs
- linuxKernel.packages.linux_6_1.rtl8189fs
- linuxKernel.packages.linux_6_1_hardened.rtl8189fs
- linuxKernel.packages.linux_latest_libre.rtl8189fs
- linuxKernel.packages.linux_libre.rtl8189fs
- linuxKernel.packages.linux_xanmod.rtl8189fs
- linuxKernel.packages.linux_xanmod_latest.rtl8189fs (linuxKernel.packages.linux_xanmod_stable.rtl8189fs)
- linuxKernel.packages.linux_zen.rtl8189fs

Remarks:
* I think 5.10 is building fine. (some transient issue)
* `bcachefs` package is already broken. (not caused by this PR)
