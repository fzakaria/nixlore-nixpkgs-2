From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821ce: fix build for kernel >= 5.17
Date: Mon, 28 Mar 2022 11:20:55 +0000
Message-ID: <166056.c1080526370@nixpkgs.nixlore.dev>
In-Reply-To: <166056@nixpkgs.nixlore.dev>
References: <166056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166056#issuecomment-1080526370
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 166056` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl8821ce
- linuxPackages_hardkernel_latest.rtl8821ce

  3 packages failed to build:

- linuxPackages_latest-libre.rtl8821ce (linuxKernel.packages.linux_latest_libre.rtl8821ce)
- linuxPackages-libre.rtl8821ce (linuxKernel.packages.linux_libre.rtl8821ce)
- linuxPackages_testing_bcachefs.rtl8821ce (linuxKernel.packages.linux_testing_bcachefs.rtl8821ce)

  16 packages built:

- linuxKernel.packages.linux_4_14.rtl8821ce
- linuxPackages_4_14_hardened.rtl8821ce (linuxKernel.packages.linux_4_14_hardened.rtl8821ce)
- linuxKernel.packages.linux_4_19.rtl8821ce
- linuxPackages_4_19_hardened.rtl8821ce (linuxKernel.packages.linux_4_19_hardened.rtl8821ce)
- linuxKernel.packages.linux_4_9.rtl8821ce
- linuxKernel.packages.linux_5_10.rtl8821ce
- linuxPackages_5_10_hardened.rtl8821ce (linuxKernel.packages.linux_5_10_hardened.rtl8821ce)
- linuxPackages.rtl8821ce (linuxKernel.packages.linux_5_15.rtl8821ce)
- linuxPackages_hardened.rtl8821ce (linuxPackages_5_15_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_16.rtl8821ce
- linuxPackages_latest.rtl8821ce (linuxKernel.packages.linux_5_17.rtl8821ce)
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxPackages_5_4_hardened.rtl8821ce (linuxKernel.packages.linux_5_4_hardened.rtl8821ce)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
