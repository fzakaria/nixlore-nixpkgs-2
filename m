From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpgerror: 1.41 -> 1.42
Date: Thu, 17 Jun 2021 23:10:27 +0000
Message-ID: <127263.c863618128@nixpkgs.nixlore.dev>
In-Reply-To: <127263@nixpkgs.nixlore.dev>
References: <127263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127263#issuecomment-863618128
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127263` at 3d723fae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  133 packages marked as broken and skipped:

- adobe-reader
- adoptopenjdk-hotspot-bin-13
- adoptopenjdk-hotspot-bin-14
- adoptopenjdk-jre-hotspot-bin-13
- adoptopenjdk-jre-hotspot-bin-14
- adoptopenjdk-jre-openj9-bin-13
- adoptopenjdk-jre-openj9-bin-14
- adoptopenjdk-openj9-bin-13
- adoptopenjdk-openj9-bin-14
- airtame
- autotrace
- blastem
- cassandra_2_1
- cassandra_2_2
- ccrtp
- clickshare-csc1
- curaByDagoma
- cura_stable
- displaycal
- dvd-slideshow
- eagle7
- electron_3
- electron_4
- electron_5
- epsxe
- erlang_basho_R16B02
- evilvte
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- git-dit
- gitin
- globalplatform
- gnash
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- go_1_14
- gogoclient
- googleearth-pro
- gppcscconnectionplugin
- gpshell
- grass
- green-pdfviewer
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- impressive
- intecture-cli
- invoice2data
- jboss
- k2pdfopt
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgcrypt_1_5
- libgroove
- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.amdgpu-pro
- linuxPackages_hardkernel_4_14.openrazer
- linuxPackages_hardkernel_4_14.prl-tools
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_4_14.virtualboxGuestAdditions
- linuxPackages_hardkernel_4_14.xpadneo
- linuxPackages_hardkernel_4_14.zfs
- linuxPackages_hardkernel_4_14.zfsStable
- linuxPackages_hardkernel_4_14.zfsUnstable
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_hardkernel_latest.amdgpu-pro
- linuxPackages_hardkernel_latest.openrazer
- linuxPackages_hardkernel_latest.prl-tools
- linuxPackages_hardkernel_latest.virtualbox
- linuxPackages_hardkernel_latest.virtualboxGuestAdditions
- linuxPackages_hardkernel_latest.xpadneo
- linuxPackages_hardkernel_latest.zfs
- linuxPackages_hardkernel_latest.zfsStable
- linuxPackages_hardkernel_latest.zfsUnstable
- loxodo
- metamorphose2
- mfcl8690cdwcupswrapper
- natron
- nomad_0_12
- obinskit
- ocropus
- odpdown
- openrw
- openssh_gssapi
- openssh_hpn
- opentsdb
- oven-media-engine
- pcsxr
- pdfdiff
- pdfread
- pgadmin
- pig
- plover.stable
- riak
- ring-daemon
- scribus
- scyther
- shellinabox
- spark
- staruml
- stepmania
- swift
- termplay
- torchat
- tvheadend
- twinkle
- unicap
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- vp
- winpdb
- xpdf
- xsw
- yaxg
- zgv

  18405 packages skipped due to time constraints:

- AusweisApp2
- CHOWTapeModel
- DisnixWebService
- EBTKS
- EmptyEpsilon
- Fabric (python38Packages.Fabric)
- MIDIVisualizer
- MMA
- OSCAR
- OVMF
- ...

  5 packages built successfully:

- libassuan
- libgcrypt
- libgpgerror
- libgpgerror-gen-posix-lock-obj
- libksba

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/libraries/libgpg-error/default.nix:10:5:
```
   |
10 |     installPhase = ''
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/libraries/libgpg-error/default.nix:5:5:
```
  |
5 |     buildPhase = ''
  |     ^
```
