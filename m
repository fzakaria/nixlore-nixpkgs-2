From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.12.0 -> unstable-2022-10-13
Date: Thu, 02 Feb 2023 22:07:10 +0000
Message-ID: <214273.c1414438862@nixpkgs.nixlore.dev>
In-Reply-To: <214273@nixpkgs.nixlore.dev>
References: <214273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214273#issuecomment-1414438862
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214273` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_14.evdi
- linuxKernel.packages.linux_4_14_hardened.evdi

  2 packages failed to build:

- displaylink
- linuxKernel.packages.linux_testing_bcachefs.evdi

  15 packages built:

- linuxKernel.packages.linux_4_19.evdi
- linuxKernel.packages.linux_4_19_hardened.evdi
- linuxKernel.packages.linux_5_10.evdi
- linuxKernel.packages.linux_5_10_hardened.evdi
- linuxKernel.packages.linux_5_15.evdi
- linuxKernel.packages.linux_hardened.evdi (linuxKernel.packages.linux_5_15_hardened.evdi)
- linuxKernel.packages.linux_5_4.evdi
- linuxKernel.packages.linux_6_1.evdi
- linuxKernel.packages.linux_6_1_hardened.evdi
- linuxKernel.packages.linux_latest_libre.evdi
- linuxKernel.packages.linux_libre.evdi
- linuxKernel.packages.linux_lqx.evdi
- linuxKernel.packages.linux_xanmod.evdi
- linuxKernel.packages.linux_xanmod_latest.evdi (linuxKernel.packages.linux_xanmod_stable.evdi)
- linuxKernel.packages.linux_zen.evdi

Unrelated to this PR
* displaylink => Requires manual download
* linux_testing_bcachefs => Is broken in master. Unrelated to this PR.
