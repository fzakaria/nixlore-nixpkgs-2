From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: add linux_{zen,lxq} to top-level
Date: Wed, 26 Apr 2023 16:16:35 +0000
Message-ID: <228164.c1523694585@nixpkgs.nixlore.dev>
In-Reply-To: <228164@nixpkgs.nixlore.dev>
References: <228164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228164#issuecomment-1523694585
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But if we search for `lnuxKernel.kernels` then all the recent ones are here:

```cmd
> rg "linuxKernel\.kernels" pkgs/top-level/
pkgs/top-level/aliases.nix
899:  linux-rt_5_10 = linuxKernel.kernels.linux_rt_5_10;
900:  linux-rt_5_15 = linuxKernel.kernels.linux_rt_5_15;
901:  linux-rt_5_4 = linuxKernel.kernels.linux_rt_5_4;
902:  linux-rt_6_1 = linuxKernel.kernels.linux_rt_6_1;
925:  linux_4_14 = linuxKernel.kernels.linux_4_14;
926:  linux_4_19 = linuxKernel.kernels.linux_4_19;
927:  linux_4_9 = linuxKernel.kernels.linux_4_9;
928:  linux_5_10 = linuxKernel.kernels.linux_5_10;
929:  linux_5_15 = linuxKernel.kernels.linux_5_15;
930:  linux_5_18 = linuxKernel.kernels.linux_5_18;
931:  linux_5_19 = linuxKernel.kernels.linux_5_19;
932:  linux_5_4 = linuxKernel.kernels.linux_5_4;
933:  linux_6_0 = linuxKernel.kernels.linux_6_0;
934:  linux_6_1 = linuxKernel.kernels.linux_6_1;
935:  linux_6_2 = linuxKernel.kernels.linux_6_2;
939:  linux_rpi0 = linuxKernel.kernels.linux_rpi1;
940:  linux_rpi02w = linuxKernel.kernels.linux_rpi3;
941:  linux_rpi1 = linuxKernel.kernels.linux_rpi1;
942:  linux_rpi2 = linuxKernel.kernels.linux_rpi2;
943:  linux_rpi3 = linuxKernel.kernels.linux_rpi3;
944:  linux_rpi4 = linuxKernel.kernels.linux_rpi4;

pkgs/top-level/all-packages.nix
26705:  linux_testing = linuxKernel.kernels.linux_testing;
26708:  linux_testing_bcachefs = linuxKernel.kernels.linux_testing_bcachefs;
26724:  linux_5_4_hardened = linuxKernel.kernels.linux_5_4_hardened;
26726:  linux_5_10_hardened = linuxKernel.kernels.linux_5_10_hardened;
26728:  linux_5_15_hardened = linuxKernel.kernels.linux_5_15_hardened;
26730:  linux_6_1_hardened = linuxKernel.kernels.linux_6_1_hardened;
26748:  linux_xanmod = linuxKernel.kernels.linux_xanmod;
26750:  linux_xanmod_stable = linuxKernel.kernels.linux_xanmod_stable;
26752:  linux_xanmod_latest = linuxKernel.kernels.linux_xanmod_latest;
```

This can be confirmed in a REPL, typing `linux_` or `linux-` and pressing tab.
Is the idea to move all variants to aliases? And why should the latest ones be removed?
