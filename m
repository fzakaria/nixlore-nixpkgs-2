From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jool: 4.1.6 -> 4.1.7
Date: Sun, 27 Feb 2022 10:48:01 +0000
Message-ID: <161915.r894488288@nixpkgs.nixlore.dev>
In-Reply-To: <161915@nixpkgs.nixlore.dev>
References: <161915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161915#pullrequestreview-894488288
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 161915` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.jool
- linuxPackages_hardkernel_latest.jool

  20 packages built:

- jool-cli
- linuxKernel.packages.linux_4_14.jool
- linuxPackages_4_14_hardened.jool (linuxKernel.packages.linux_4_14_hardened.jool)
- linuxKernel.packages.linux_4_19.jool
- linuxPackages_4_19_hardened.jool (linuxKernel.packages.linux_4_19_hardened.jool)
- linuxKernel.packages.linux_4_4.jool
- linuxKernel.packages.linux_4_9.jool
- linuxPackages.jool (linuxKernel.packages.linux_5_10.jool)
- linuxPackages_hardened.jool (linuxPackages_5_10_hardened.jool)
- linuxKernel.packages.linux_5_15.jool
- linuxPackages_5_15_hardened.jool (linuxKernel.packages.linux_5_15_hardened.jool)
- linuxPackages_latest.jool (linuxKernel.packages.linux_5_16.jool)
- linuxKernel.packages.linux_5_4.jool
- linuxPackages_5_4_hardened.jool (linuxKernel.packages.linux_5_4_hardened.jool)
- linuxPackages_latest-libre.jool (linuxKernel.packages.linux_latest_libre.jool)
- linuxPackages-libre.jool (linuxKernel.packages.linux_libre.jool)
- linuxPackages_lqx.jool (linuxKernel.packages.linux_lqx.jool)
- linuxPackages_testing_bcachefs.jool (linuxKernel.packages.linux_testing_bcachefs.jool)
- linuxPackages_xanmod.jool (linuxKernel.packages.linux_xanmod.jool)
- linuxPackages_zen.jool (linuxKernel.packages.linux_zen.jool)

Minimal changelog, only the addition of a configure option to not use iptables

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
