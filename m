From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-21.05] kbd: patch paths to decompressors
Date: Tue, 01 Jun 2021 01:26:12 +0000
Message-ID: <125143.c851742439@nixpkgs.nixlore.dev>
In-Reply-To: <125143@nixpkgs.nixlore.dev>
References: <125143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125143#issuecomment-851742439
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125143` at a9f68500 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  157 packages marked as broken and skipped:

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
- attract-mode
- autotrace
- blastem
- cassandra_2_1
- cassandra_2_2
- clickshare-csc1
- curaByDagoma
- cura_stable
- cuter
- displaycal
- docear
- dockbarx
- dr14_tmeter
- dvd-slideshow
- eagle7
- electron_3
- electron_4
- electron_5
- epsxe
- erlangR18
- erlangR19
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
- gvisor
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hplipWithPlugin_3_16_11
- hplipWithPlugin_3_18_5
- hplip_3_16_11
- hplip_3_18_5
- hydrus
- ib-controller
- ib-tws
- impressive
- intecture-cli
- invoice2data
- javacard-devkit
- jboss
- jre8Plugin
- jrePlugin
- k2pdfopt
- keyfinder
- lfe_1_2
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- libvirt_5_9_0
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_4_14.amdgpu-pro
- linuxPackages_hardkernel_4_14.dpdk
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
- linuxPackages_hardkernel_latest.dpdk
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
- oraclejdk
- oraclejdk8
- oraclejre
- oraclejre8
- oven-media-engine
- pcsxr
- pdfdiff
- pdfread
- pgadmin
- pig
- plover.stable
- processing
- riak
- ring-daemon
- scribus
- scyther
- shellinabox
- spark
- sqldeveloper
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
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xpdf
- xsw
- yaws
- yaxg
- zgv

  4 packages failed to build:

- linuxPackages_4_19.amdgpu-pro <https://gist.github.com/31f4e040af0928d2aaa6f1a62157d155>
- linuxPackages_4_9.amdgpu-pro <https://gist.github.com/4fa9bfcdf1843f522c6325ee863580fd>
- linuxPackages_testing_bcachefs.amdgpu-pro <https://gist.github.com/23a6da036d6f03a28c1093a85a5275c6>
- linuxPackages_zen.amdgpu-pro <https://gist.github.com/1ee7e0a524b20db58f152df93d4657f7>

  18125 packages skipped due to time constraints:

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

  25 packages built successfully:

- at-spi2-atk
- at-spi2-core
- avahi
- cryptsetup
- cups
- dbus
- dbus-glib
- dconf (gnome.dconf ,xfce.dconf)
- dysnomia
- libgudev (gnome.libgudev)
- kbd
- libfido2
- libinput
- libjack2
- libudev0-shim
- libusb1
- libwacom
- lvm2
- media-player-info
- molly-guard
- openssh
- python38Packages.pyudev
- udev (systemd)
- systemdMinimal
- wrapGAppsNoGuiHook

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
