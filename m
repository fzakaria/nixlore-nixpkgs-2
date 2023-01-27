From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jool: 4.1.8 -> 4.1.9
Date: Fri, 27 Jan 2023 01:31:18 +0000
Message-ID: <212872.c1405901600@nixpkgs.nixlore.dev>
In-Reply-To: <212872@nixpkgs.nixlore.dev>
References: <212872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212872#issuecomment-1405901600
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 212872` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- linuxKernel.packages.linux_testing_bcachefs.jool

  18 packages built:

- jool-cli
- linuxKernel.packages.linux_4_14.jool
- linuxKernel.packages.linux_4_14_hardened.jool
- linuxKernel.packages.linux_4_19.jool
- linuxKernel.packages.linux_4_19_hardened.jool
- linuxKernel.packages.linux_5_10.jool
- linuxKernel.packages.linux_5_10_hardened.jool
- linuxKernel.packages.linux_5_15.jool
- linuxKernel.packages.linux_hardened.jool (linuxKernel.packages.linux_5_15_hardened.jool)
- linuxKernel.packages.linux_5_4.jool
- linuxKernel.packages.linux_6_1.jool
- linuxKernel.packages.linux_6_1_hardened.jool
- linuxKernel.packages.linux_latest_libre.jool
- linuxKernel.packages.linux_libre.jool
- linuxKernel.packages.linux_lqx.jool
- linuxKernel.packages.linux_xanmod.jool
- linuxKernel.packages.linux_xanmod_latest.jool (linuxKernel.packages.linux_xanmod_stable.jool)
- linuxKernel.packages.linux_zen.jool

linux_bcachefs itself has been failing for long.
