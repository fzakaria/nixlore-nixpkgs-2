From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: add ASIX ax99100 out of tree kernel module
Date: Wed, 22 Jun 2022 11:11:20 +0000
Message-ID: <178547.c1162964810@nixpkgs.nixlore.dev>
In-Reply-To: <178547@nixpkgs.nixlore.dev>
References: <178547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178547#issuecomment-1162964810
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 178547` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.ax99100
- linuxKernel.packages.linux_5_18.ax99100
- linuxKernel.packages.linux_5_18_hardened.ax99100
- linuxKernel.packages.linux_latest_libre.ax99100
- linuxKernel.packages.linux_xanmod_latest.ax99100
- linuxKernel.packages.linux_zen.ax99100
- linuxPackages_5_18_hardened.ax99100
- linuxPackages_hardkernel_latest.ax99100
- linuxPackages_latest-libre.ax99100
- linuxPackages_latest.ax99100
- linuxPackages_xanmod_latest.ax99100
- linuxPackages_zen.ax99100

  17 packages failed to build:

- linuxKernel.packages.linux_4_14.ax99100
- linuxPackages_4_14_hardened.ax99100 (linuxKernel.packages.linux_4_14_hardened.ax99100)
- linuxKernel.packages.linux_4_19.ax99100
- linuxPackages_4_19_hardened.ax99100 (linuxKernel.packages.linux_4_19_hardened.ax99100)
- linuxKernel.packages.linux_4_9.ax99100
- linuxKernel.packages.linux_5_10.ax99100
- linuxPackages_5_10_hardened.ax99100 (linuxKernel.packages.linux_5_10_hardened.ax99100)
- linuxPackages.ax99100 (linuxKernel.packages.linux_5_15.ax99100)
- linuxPackages_hardened.ax99100 (linuxPackages_5_15_hardened.ax99100)
- linuxKernel.packages.linux_5_17.ax99100
- linuxPackages_5_17_hardened.ax99100 (linuxKernel.packages.linux_5_17_hardened.ax99100)
- linuxKernel.packages.linux_5_4.ax99100
- linuxPackages_5_4_hardened.ax99100 (linuxKernel.packages.linux_5_4_hardened.ax99100)
- linuxPackages-libre.ax99100 (linuxKernel.packages.linux_libre.ax99100)
- linuxPackages_lqx.ax99100 (linuxKernel.packages.linux_lqx.ax99100)
- linuxPackages_testing_bcachefs.ax99100 (linuxKernel.packages.linux_testing_bcachefs.ax99100)
- linuxPackages_xanmod.ax99100 (linuxKernel.packages.linux_xanmod.ax99100)
