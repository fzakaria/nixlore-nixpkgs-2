From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] Fix packages broken by gcc 10->11 update
Date: Sun, 29 May 2022 11:41:11 +0000
Message-ID: <175177.c1140430774@nixpkgs.nixlore.dev>
In-Reply-To: <175177@nixpkgs.nixlore.dev>
References: <175177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175177#issuecomment-1140430774
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25 packages failed to build:
> clingcon djv dl-poly-classic-mpi dxx-rebirth freeswitch gammy getdp hobbes mars miniaudicle mrustc-bootstrap nano-wallet openvino oxen pianobooster python310Packages.openvino python39Packages.openvino rss-glx sonic-lineup spring springLobby stuntrally tracebox webrtc-audio-processing_1 yafaray-core

42 packages built:
> cxxtools dbxml diopser ericw-tools fluxus flwrap gcc10StdenvCompat gebaar-libinput gosmore gsmlib idsk iqueue jigdo libdynd pktgen loki mitscheme mitschemeX11 mkcue mps non obliv-c openclonk opendbx percona-server percona-xtrabackup percona-xtrabackup_2_4 python310Packages.dynd python39Packages.dynd strelka swfmill swiftshader textadept11 tiscamera tntdb tntnet tora ucg uri wxcam xc3sprog xqilla

These packages couldn't be fixed-up automatically: 
> cemu cntk copper d-seams grub4dos gscrabble gst_all_1.gstreamermm halide ifcopenshell klee ksmoothdock libsForQt514.qt5.qtwebengine libsForQt514.qtwebengine linuxKernel.kernels.linux_4_14_hardened linuxKernel.kernels.linux_mptcp_95 linuxKernel.packages.hardkernel_4_14.pktgen linuxKernel.packages.linux_4_14.pktgen linuxKernel.packages.linux_4_14_hardened.pktgen linuxKernel.packages.linux_4_19.pktgen linuxKernel.packages.linux_4_19_hardened.pktgen linuxKernel.packages.linux_4_9.pktgen linuxKernel.packages.linux_5_10.pktgen linuxKernel.packages.linux_5_10_hardened.pktgen linuxKernel.packages.linux_5_15.pktgen linuxKernel.packages.linux_5_15_hardened.pktgen linuxKernel.packages.linux_5_17.pktgen linuxKernel.packages.linux_5_4.pktgen linuxKernel.packages.linux_5_4_hardened.pktgen linuxKernel.packages.linux_hardened.pktgen linuxKernel.packages.linux_latest_libre.pktgen linuxKernel.packages.linux_libre.pktgen linuxKernel.packages.linux_lqx.pktgen linuxKernel.packages.linux_testing_bcachefs.pktgen linuxKernel.packages.linux_xanmod.pktgen linuxKernel.packages.linux_zen.pktgen linuxPackages-libre.pktgen linuxPackages.pktgen linuxPackages_4_14_hardened.pktgen linuxPackages_4_19_hardened.pktgen linuxPackages_5_10_hardened.pktgen linuxPackages_5_15_hardened.pktgen linuxPackages_5_4_hardened.pktgen linuxPackages_hardened.pktgen linuxPackages_hardkernel_latest.pktgen linuxPackages_latest-libre.pktgen linuxPackages_latest.pktgen linuxPackages_lqx.pktgen linuxPackages_testing_bcachefs.pktgen linuxPackages_xanmod.pktgen linuxPackages_zen.pktgen linux_mptcp mitschemeX11 mozart2 mythtv onioncircuits partio perseus pulseview python310Packages.graphite_api python310Packages.ifcopenshell python310Packages.openvino python310Packages.pyramid_jinja2 python310Packages.softlayer python310Packages.sphinx-markdown-parser python310Packages.torchinfo python310Packages.wasmer-compiler-llvm python310Packages.wasmerPackages.wasmer-compiler-llvm python39Packages.graphite_api python39Packages.ifcopenshell python39Packages.modeled python39Packages.openvino python39Packages.pymc3 python39Packages.pyramid_jinja2 python39Packages.softlayer python39Packages.sphinx-markdown-parser python39Packages.torchinfo python39Packages.wasmer-compiler-llvm python39Packages.wasmerPackages.wasmer-compiler-llvm qt514.qtwebengine retroshare sta xorg.xf86videoglint xorg.xf86videosuncg6 xorg.xf86videosunffb xorg.xf86videosunleo xorg.xf86videotrident
