From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Fri, 03 Nov 2023 15:46:57 +0000
Message-ID: <249947.c1792681413@nixpkgs.nixlore.dev>
In-Reply-To: <249947@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#issuecomment-1792681413
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249947` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- redpanda-server

  13 packages failed to build:

- linuxPackages_4_19_hardened.sysdig (linuxKernel.packages.linux_4_19_hardened.sysdig)
- linuxPackages_5_4_hardened.sysdig (linuxKernel.packages.linux_5_4_hardened.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_6_6.sysdig)
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages_zen.sysdig (linuxKernel.packages.linux_zen.sysdig)
- mir
- mir.dev
- mir.doc
- miriway
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip ,rocmPackages_5.mivisionx ,rocmPackages_5.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_5.mivisionx-cpu)
- rocmPackages.mivisionx-opencl (rocmPackages_5.mivisionx-opencl)
- xfitter

  86 packages built:

- ashuffle
- blender
- blender-hip
- bloom
- brise
- calamares
- calamares-nixos
- contour
- contour.terminfo
- coreboot-configurator
- d-seams
- dcgm
- ebpf-verifier
- emacsPackages.rime
- embree
- embree2
- facter
- fcitx5-rime
- huggle
- ibus-engines.rime
- interception-tools
- ip2unix
- jami
- krita
- librime
- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxPackages_5_10_hardened.sysdig (linuxKernel.packages.linux_5_10_hardened.sysdig)
- linuxKernel.packages.linux_5_15.sysdig
- linuxPackages_5_15_hardened.sysdig (linuxKernel.packages.linux_5_15_hardened.sysdig)
- linuxKernel.packages.linux_5_4.sysdig
- linuxPackages.sysdig (linuxKernel.packages.linux_6_1.sysdig)
- linuxPackages_hardened.sysdig (linuxPackages_6_1_hardened.sysdig)
- linuxKernel.packages.linux_6_5.sysdig
- linuxPackages_6_5_hardened.sysdig (linuxKernel.packages.linux_6_5_hardened.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_lqx.sysdig (linuxKernel.packages.linux_lqx.sysdig)
- linuxPackages_testing_bcachefs.sysdig (linuxKernel.packages.linux_testing_bcachefs.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig ,linuxPackages_xanmod_stable.sysdig)
- lomiri.deviceinfo
- lomiri.deviceinfo.bin
- lomiri.deviceinfo.dev
- luaformatter
- micromamba
- mongodb (mongodb-6_0)
- mongodb-4_4
- mongodb-5_0
- nnpdf (python311Packages.nnpdf)
- olive-editor
- opencolorio
- openimageio
- openimageio.bin
- openimageio.dev
- openimageio.doc
- openloco
- openmw
- openmw-tes3mp
- openxcom
- osl
- pdns
- portmod
- portmod.dist
- prometheus-dcgm-exporter
- python310Packages.n3fit
- python310Packages.n3fit.dist
- python310Packages.nnpdf
- python310Packages.validphys2
- python310Packages.validphys2.dist
- python311Packages.n3fit
- python311Packages.n3fit.dist
- validphys2 (python311Packages.validphys2)
- validphys2.dist (python311Packages.validphys2.dist)
- qdmr
- qtcreator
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
- yaml-cpp

---

Checked failure reasons, saw nothing that would be caused by this PR as you mentioned. Checked `mir` and `miriway` by applying #255029 on top to fix the tests, also works. Aside from the question of the SIMD flags, LGTM.
