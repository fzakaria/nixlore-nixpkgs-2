From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [22.05] backport lttng fixes
Date: Tue, 01 Nov 2022 11:08:27 +0000
Message-ID: <198920.c1298363542@nixpkgs.nixlore.dev>
In-Reply-To: <198920@nixpkgs.nixlore.dev>
References: <198920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198920#issuecomment-1298363542
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198920` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.lttng-modules
- linuxKernel.packages.linux_5_10.lttng-modules
- linuxKernel.packages.linux_5_10_hardened.lttng-modules
- linuxKernel.packages.linux_testing_bcachefs.lttng-modules
- linuxPackages_5_10_hardened.lttng-modules
- linuxPackages_hardkernel_latest.lttng-modules
- linuxPackages_testing_bcachefs.lttng-modules

  2 packages failed to build:

- linuxPackages_latest.lttng-modules (linuxKernel.packages.linux_6_0.lttng-modules)
- linuxPackages_latest-libre.lttng-modules (linuxKernel.packages.linux_latest_libre.lttng-modules)

  17 packages built:

- linuxKernel.packages.linux_4_14.lttng-modules
- linuxPackages_4_14_hardened.lttng-modules (linuxKernel.packages.linux_4_14_hardened.lttng-modules)
- linuxKernel.packages.linux_4_19.lttng-modules
- linuxPackages_4_19_hardened.lttng-modules (linuxKernel.packages.linux_4_19_hardened.lttng-modules)
- linuxKernel.packages.linux_4_9.lttng-modules
- linuxPackages.lttng-modules (linuxKernel.packages.linux_5_15.lttng-modules)
- linuxPackages_hardened.lttng-modules (linuxPackages_5_15_hardened.lttng-modules)
- linuxKernel.packages.linux_5_19.lttng-modules
- linuxKernel.packages.linux_5_19_hardened.lttng-modules
- linuxKernel.packages.linux_5_4.lttng-modules
- linuxPackages-libre.lttng-modules (linuxKernel.packages.linux_libre.lttng-modules)
- linuxPackages_lqx.lttng-modules (linuxKernel.packages.linux_lqx.lttng-modules)
- linuxPackages_xanmod.lttng-modules (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod_latest.lttng-modules (linuxKernel.packages.linux_xanmod_latest.lttng-modules)
- linuxPackages_xanmod_tt.lttng-modules (linuxKernel.packages.linux_xanmod_tt.lttng-modules)
- linuxPackages_zen.lttng-modules (linuxKernel.packages.linux_zen.lttng-modules)
- lttng-tools
