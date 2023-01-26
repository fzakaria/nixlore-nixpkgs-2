From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ax99100: fix build on newer kernels
Date: Thu, 26 Jan 2023 08:03:17 +0000
Message-ID: <212634.c1404663955@nixpkgs.nixlore.dev>
In-Reply-To: <212634@nixpkgs.nixlore.dev>
References: <212634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212634#issuecomment-1404663955
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 212634` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.ax99100
- linuxKernel.packages.linux_4_14.ax99100
- linuxKernel.packages.linux_4_14_hardened.ax99100
- linuxKernel.packages.linux_4_19.ax99100
- linuxKernel.packages.linux_4_19_hardened.ax99100
- linuxPackages_4_14_hardened.ax99100
- linuxPackages_4_19_hardened.ax99100
- linuxPackages_hardkernel_latest.ax99100

  1 package failed to build:

- linuxPackages_testing_bcachefs.ax99100 (linuxKernel.packages.linux_testing_bcachefs.ax99100)

  13 packages built:

- linuxKernel.packages.linux_5_10.ax99100
- linuxPackages_5_10_hardened.ax99100 (linuxKernel.packages.linux_5_10_hardened.ax99100)
- linuxPackages.ax99100 (linuxKernel.packages.linux_5_15.ax99100)
- linuxPackages_hardened.ax99100 (linuxPackages_5_15_hardened.ax99100)
- linuxKernel.packages.linux_5_4.ax99100
- linuxPackages_latest.ax99100 (linuxKernel.packages.linux_6_1.ax99100)
- linuxPackages_6_1_hardened.ax99100 (linuxKernel.packages.linux_6_1_hardened.ax99100)
- linuxPackages_latest-libre.ax99100 (linuxKernel.packages.linux_latest_libre.ax99100)
- linuxPackages-libre.ax99100 (linuxKernel.packages.linux_libre.ax99100)
- linuxPackages_lqx.ax99100 (linuxKernel.packages.linux_lqx.ax99100)
- linuxPackages_xanmod.ax99100 (linuxKernel.packages.linux_xanmod.ax99100)
- linuxPackages_xanmod_latest.ax99100 (linuxKernel.packages.linux_xanmod_latest.ax99100 ,linuxPackages_xanmod_stable.ax99100)
- linuxPackages_zen.ax99100 (linuxKernel.packages.linux_zen.ax99100)
