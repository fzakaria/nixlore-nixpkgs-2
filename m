From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaml-cpp*: Refactor, rename, adopt
Date: Thu, 02 Feb 2023 16:31:55 +0000
Message-ID: <213490.c1414026361@nixpkgs.nixlore.dev>
In-Reply-To: <213490@nixpkgs.nixlore.dev>
References: <213490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213490#issuecomment-1414026361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 213490` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- fcitx-engines.rime
- linuxKernel.packages.hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig
- luxcorerender

  4 packages failed to build:

- linuxPackages_4_14_hardened.sysdig (linuxKernel.packages.linux_4_14_hardened.sysdig)
- linuxPackages_4_19_hardened.sysdig (linuxKernel.packages.linux_4_19_hardened.sysdig)
- linuxPackages_testing_bcachefs.sysdig (linuxKernel.packages.linux_testing_bcachefs.sysdig)
- python311Packages.validphys2

  65 packages built:

- ashuffle
- blender
- blender-hip
- brise
- calamares
- calamares-nixos
- contour
- coreboot-configurator
- d-seams
- embree
- embree2
- facter
- fcitx5-rime
- huggle
- ibus-engines.rime
- interception-tools
- ip2unix
- jami-client
- jami-daemon
- librime
- linuxKernel.packages.linux_4_14.sysdig
- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxPackages_5_10_hardened.sysdig (linuxKernel.packages.linux_5_10_hardened.sysdig)
- linuxPackages.sysdig (linuxKernel.packages.linux_5_15.sysdig)
- linuxPackages_hardened.sysdig (linuxPackages_5_15_hardened.sysdig)
- linuxKernel.packages.linux_5_4.sysdig
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_6_1.sysdig)
- linuxPackages_6_1_hardened.sysdig (linuxKernel.packages.linux_6_1_hardened.sysdig)
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_lqx.sysdig (linuxKernel.packages.linux_lqx.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig ,linuxPackages_xanmod_stable.sysdig)
- linuxPackages_zen.sysdig (linuxKernel.packages.linux_zen.sysdig)
- luaformatter
- micromamba
- mir
- mongodb (mongodb-6_0)
- mongodb-4_2
- mongodb-4_4
- mongodb-5_0
- nnpdf (python310Packages.nnpdf)
- opencolorio
- openimageio
- openxcom
- osl
- osm2xmap
- pdns
- python310Packages.bpycv
- validphys2 (python310Packages.validphys2)
- python311Packages.nnpdf
- rime-data
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sysdig
- thinkfan
- timeloop
- torrenttools
- way-displays
- xfitter
- yaml-cpp
- yaml-cpp_0_3

---

hardened and testing kernel can be ignored, python311Packages.validphys2 is already broken on master
