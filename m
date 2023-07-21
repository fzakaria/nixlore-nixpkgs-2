From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanout: init at unstable-2023-07-21
Date: Fri, 21 Jul 2023 15:04:10 +0000
Message-ID: <244599.c1645732541@nixpkgs.nixlore.dev>
In-Reply-To: <244599@nixpkgs.nixlore.dev>
References: <244599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244599#issuecomment-1645732541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 244599` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.fanout
- linuxPackages_hardkernel_latest.fanout

  15 packages failed to build:

- linuxKernel.packages.linux_4_14.fanout
- linuxPackages_4_14_hardened.fanout (linuxKernel.packages.linux_4_14_hardened.fanout)
- linuxKernel.packages.linux_4_19.fanout
- linuxPackages_4_19_hardened.fanout (linuxKernel.packages.linux_4_19_hardened.fanout)
- linuxKernel.packages.linux_5_4.fanout
- linuxPackages_5_4_hardened.fanout (linuxKernel.packages.linux_5_4_hardened.fanout)
- linuxKernel.packages.linux_6_3.fanout
- linuxPackages_6_3_hardened.fanout (linuxKernel.packages.linux_6_3_hardened.fanout)
- linuxPackages_latest.fanout (linuxKernel.packages.linux_6_4.fanout)
- linuxPackages_6_4_hardened.fanout (linuxKernel.packages.linux_6_4_hardened.fanout)
- linuxPackages_latest-libre.fanout (linuxKernel.packages.linux_latest_libre.fanout)
- linuxPackages_lqx.fanout (linuxKernel.packages.linux_lqx.fanout)
- linuxPackages_testing_bcachefs.fanout (linuxKernel.packages.linux_testing_bcachefs.fanout)
- linuxPackages_xanmod_latest.fanout (linuxKernel.packages.linux_xanmod_latest.fanout ,linuxPackages_xanmod_stable.fanout)
- linuxPackages_zen.fanout (linuxKernel.packages.linux_zen.fanout)

  8 packages built:

- linuxKernel.packages.linux_5_10.fanout
- linuxPackages_5_10_hardened.fanout (linuxKernel.packages.linux_5_10_hardened.fanout)
- linuxKernel.packages.linux_5_15.fanout
- linuxPackages_5_15_hardened.fanout (linuxKernel.packages.linux_5_15_hardened.fanout)
- linuxPackages.fanout (linuxKernel.packages.linux_6_1.fanout)
- linuxPackages_hardened.fanout (linuxPackages_6_1_hardened.fanout)
- linuxPackages-libre.fanout (linuxKernel.packages.linux_libre.fanout)
- linuxPackages_xanmod.fanout (linuxKernel.packages.linux_xanmod.fanout)
