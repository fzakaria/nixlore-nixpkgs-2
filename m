From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lttng-modules: 2.13.4 -> 2.13.8
Date: Thu, 02 Feb 2023 21:36:01 +0000
Message-ID: <214258.c1414405511@nixpkgs.nixlore.dev>
In-Reply-To: <214258@nixpkgs.nixlore.dev>
References: <214258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214258#issuecomment-1414405511
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214258` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.lttng-modules
- linuxKernel.packages.linux_5_10_hardened.lttng-modules
- linuxKernel.packages.linux_5_4.lttng-modules

  1 package failed to build:

- linuxKernel.packages.linux_testing_bcachefs.lttng-modules

  14 packages built:

- linuxKernel.packages.linux_4_14.lttng-modules
- linuxKernel.packages.linux_4_14_hardened.lttng-modules
- linuxKernel.packages.linux_4_19.lttng-modules
- linuxKernel.packages.linux_4_19_hardened.lttng-modules
- linuxKernel.packages.linux_5_15.lttng-modules
- linuxKernel.packages.linux_hardened.lttng-modules (linuxKernel.packages.linux_5_15_hardened.lttng-modules)
- linuxKernel.packages.linux_6_1.lttng-modules
- linuxKernel.packages.linux_6_1_hardened.lttng-modules
- linuxKernel.packages.linux_latest_libre.lttng-modules
- linuxKernel.packages.linux_libre.lttng-modules
- linuxKernel.packages.linux_lqx.lttng-modules
- linuxKernel.packages.linux_xanmod.lttng-modules
- linuxKernel.packages.linux_xanmod_latest.lttng-modules (linuxKernel.packages.linux_xanmod_stable.lttng-modules)
- linuxKernel.packages.linux_zen.lttng-modules

Note:
  * linux_testing_bcachefs is broken at master. Unrelated to this PR.
