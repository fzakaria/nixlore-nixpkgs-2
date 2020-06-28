From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.e1000e: 3.3.5.3 -> 3.8.4
Date: Sun, 28 Jun 2020 00:50:36 +0000
Message-ID: <91444.c650658728@nixpkgs.nixlore.dev>
In-Reply-To: <91444@nixpkgs.nixlore.dev>
References: <91444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91444#issuecomment-650658728
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this when building with `nixpkgs-review` above:

```
  source root is e1000e-3.8.4
  setting SOURCE_DATE_EPOCH to timestamp 1584260392 of file e1000e-3.8.4/SUMS
  patching sources
  configuring
  building
  build flags: -j12 -l12 SHELL=/nix/store/5hplxs3kprdp6v62qk3di6a1m1s1paiq-bash-4.4-p23/bin/bash BUILD_KERNEL=4.9.228
  common.mk:85: *** Kernel header files not in any of the expected locations.
  common.mk:86: *** Install the appropriate kernel development package, e.g.
  common.mk:87: *** kernel-devel, for building kernel modules and try again.  Stop.
  builder for '/nix/store/d1nvrxcj25g41qxqhz4dnfn261xmcdzh-e1000e-3.8.4-4.9.228.drv' failed with exit code 2
```
