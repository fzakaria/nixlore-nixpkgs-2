From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Mon, 03 Jul 2023 13:18:43 +0000
Message-ID: <238777.c1618247231@nixpkgs.nixlore.dev>
In-Reply-To: <238777@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#issuecomment-1618247231
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238777` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  22 packages failed to build:

- linuxKernel.packages.linux_4_14.esdm_es
- linuxKernel.packages.linux_4_14_hardened.esdm_es
- linuxKernel.packages.linux_4_19.esdm_es
- linuxKernel.packages.linux_4_19_hardened.esdm_es
- linuxKernel.packages.linux_5_10.esdm_es
- linuxKernel.packages.linux_5_10_hardened.esdm_es
- linuxKernel.packages.linux_5_15.esdm_es
- linuxKernel.packages.linux_5_15_hardened.esdm_es
- linuxKernel.packages.linux_5_4.esdm_es
- linuxKernel.packages.linux_5_4_hardened.esdm_es
- linuxKernel.packages.linux_6_1.esdm_es
- linuxKernel.packages.linux_hardened.esdm_es (linuxKernel.packages.linux_6_1_hardened.esdm_es)
- linuxKernel.packages.linux_6_3.esdm_es
- linuxKernel.packages.linux_6_3_hardened.esdm_es
- linuxKernel.packages.linux_6_4.esdm_es
- linuxKernel.packages.linux_latest_libre.esdm_es
- linuxKernel.packages.linux_libre.esdm_es
- linuxKernel.packages.linux_lqx.esdm_es
- linuxKernel.packages.linux_testing_bcachefs.esdm_es
- linuxKernel.packages.linux_xanmod.esdm_es
- linuxKernel.packages.linux_xanmod_latest.esdm_es (linuxKernel.packages.linux_xanmod_stable.esdm_es)
- linuxKernel.packages.linux_zen.esdm_es

  1 package built:

- esdm
