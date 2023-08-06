From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyrender: init at 0.1.45
Date: Sun, 06 Aug 2023 03:39:02 +0000
Message-ID: <202434.c1666698416@nixpkgs.nixlore.dev>
In-Reply-To: <202434@nixpkgs.nixlore.dev>
References: <202434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202434#issuecomment-1666698416
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202434` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ib-controller

  72 packages built:

- friture
- friture.dist
- gnss-sdr
- gnuradio
- gnuradio3_9
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradio3_9Packages.gnuradio
- gnuradio3_9Packages.grnet
- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev
- gnuradioPackages.gnuradio
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- mnemosyne
- mnemosyne.dist
- mymcplus
- mymcplus.dist
- napari (python310Packages.napari)
- napari.dist (python310Packages.napari.dist)
- opcua-client-gui
- opcua-client-gui.dist
- plots
- plots.dist
- printrun
- printrun.dist
- python310Packages.binwalk-full
- python310Packages.binwalk-full.dist
- python310Packages.boxx
- python310Packages.boxx.dist
- python310Packages.bpycv
- python310Packages.bpycv.dist
- python310Packages.enamlx
- python310Packages.enamlx.dist
- python310Packages.pyopengl
- python310Packages.pyopengl.dist
- python310Packages.pyqtgraph
- python310Packages.pyqtgraph.dist
- python310Packages.pyrender
- python310Packages.pyrender.dist
- spyder (python310Packages.spyder)
- spyder.dist (python310Packages.spyder.dist)
- python310Packages.stytra
- python310Packages.stytra.dist
- python310Packages.zcs
- python310Packages.zcs.dist
- python311Packages.binwalk-full
- python311Packages.binwalk-full.dist
- python311Packages.enamlx
- python311Packages.enamlx.dist
- python311Packages.pyopengl
- python311Packages.pyopengl.dist
- python311Packages.pyqtgraph
- python311Packages.pyqtgraph.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- python311Packages.spyder
- python311Packages.spyder.dist
- run-scaled
- steamos-devkit
- steamos-devkit.dist
- tribler
- video2midi
- xpra
- xpra.dist
- xpraWithNvenc
- xpraWithNvenc.dist

ib-controller seemed to fail to build due two sources going 404:
```
error: builder for '/nix/store/ysjf2sb5zckwff5n1g0yairz7f55qlrr-jdk-8u281-linux-x64.tar.gz.drv' failed with exit code 1;
error: builder for '/nix/store/lk5c476qw3qrci4rn1xx9fpi5ypwdfbd-ibtws_9542.jar.drv' failed with exit code 1;
```
