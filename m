From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanout: init at unstable-2023-07-21
Date: Fri, 21 Jul 2023 16:06:23 +0000
Message-ID: <244599.c1645811064@nixpkgs.nixlore.dev>
In-Reply-To: <244599@nixpkgs.nixlore.dev>
References: <244599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244599#issuecomment-1645811064
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be working now:

Result of `nixpkgs-review pr 244599` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages built:

- linuxKernel.packages.linux_4_14.fanout
- linuxKernel.packages.linux_4_14_hardened.fanout
- linuxKernel.packages.linux_4_19.fanout
- linuxKernel.packages.linux_4_19_hardened.fanout
- linuxKernel.packages.linux_5_10.fanout
- linuxKernel.packages.linux_5_10_hardened.fanout
- linuxKernel.packages.linux_5_15.fanout
- linuxKernel.packages.linux_5_15_hardened.fanout
- linuxKernel.packages.linux_5_4.fanout
- linuxKernel.packages.linux_5_4_hardened.fanout
- linuxKernel.packages.linux_6_1.fanout
- linuxKernel.packages.linux_hardened.fanout (linuxKernel.packages.linux_6_1_hardened.fanout)
- linuxKernel.packages.linux_6_3.fanout
- linuxKernel.packages.linux_6_3_hardened.fanout
- linuxKernel.packages.linux_6_4.fanout
- linuxKernel.packages.linux_6_4_hardened.fanout
- linuxKernel.packages.linux_latest_libre.fanout
- linuxKernel.packages.linux_libre.fanout
- linuxKernel.packages.linux_lqx.fanout
- linuxKernel.packages.linux_testing_bcachefs.fanout
- linuxKernel.packages.linux_xanmod.fanout
- linuxKernel.packages.linux_xanmod_latest.fanout (linuxKernel.packages.linux_xanmod_stable.fanout)
- linuxKernel.packages.linux_zen.fanout
