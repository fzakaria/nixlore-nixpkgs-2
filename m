From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl88x2bu: 2022-05-23 -> 2022-08-18
Date: Fri, 19 Aug 2022 20:42:12 +0000
Message-ID: <187457.c1221077604@nixpkgs.nixlore.dev>
In-Reply-To: <187457@nixpkgs.nixlore.dev>
References: <187457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187457#issuecomment-1221077604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 187457` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.rtl88x2bu
- linuxKernel.packages.linux_testing_bcachefs.rtl88x2bu
- linuxPackages_hardkernel_latest.rtl88x2bu
- linuxPackages_testing_bcachefs.rtl88x2bu

  2 packages failed to build and already failed to build on hydra master:

- linuxPackages_5_4_hardened.rtl88x2bu: log was empty
- linuxPackages_latest-libre.rtl88x2bu: log was empty

  2 packages failed to build and are new build failures:

- (linuxKernel.packages.linux_5_4_hardened.rtl88x2bu): log was empty
- (linuxKernel.packages.linux_latest_libre.rtl88x2bu): log was empty

19 packages built:

- linuxKernel.packages.linux_4_14.rtl88x2bu
- linuxPackages_4_14_hardened.rtl88x2bu (linuxKernel.packages.linux_4_14_hardened.rtl88x2bu)
- linuxKernel.packages.linux_4_19.rtl88x2bu
- linuxPackages_4_19_hardened.rtl88x2bu (linuxKernel.packages.linux_4_19_hardened.rtl88x2bu)
- linuxKernel.packages.linux_4_9.rtl88x2bu
- linuxKernel.packages.linux_5_10.rtl88x2bu
- linuxPackages_5_10_hardened.rtl88x2bu (linuxKernel.packages.linux_5_10_hardened.rtl88x2bu)
- linuxPackages.rtl88x2bu (linuxKernel.packages.linux_5_15.rtl88x2bu)
- linuxPackages_hardened.rtl88x2bu (linuxPackages_5_15_hardened.rtl88x2bu)
- linuxKernel.packages.linux_5_18.rtl88x2bu
- linuxPackages_5_18_hardened.rtl88x2bu (linuxKernel.packages.linux_5_18_hardened.rtl88x2bu)
- linuxPackages_latest.rtl88x2bu (linuxKernel.packages.linux_5_19.rtl88x2bu)
- linuxKernel.packages.linux_5_4.rtl88x2bu
- linuxPackages-libre.rtl88x2bu (linuxKernel.packages.linux_libre.rtl88x2bu)
- linuxPackages_lqx.rtl88x2bu (linuxKernel.packages.linux_lqx.rtl88x2bu)
- linuxPackages_xanmod.rtl88x2bu (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod_latest.rtl88x2bu (linuxKernel.packages.linux_xanmod_latest.rtl88x2bu)
- linuxPackages_xanmod_tt.rtl88x2bu (linuxKernel.packages.linux_xanmod_tt.rtl88x2bu)
- linuxPackages_zen.rtl88x2bu (linuxKernel.packages.linux_zen.rtl88x2bu)
