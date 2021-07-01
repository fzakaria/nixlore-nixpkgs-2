From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libconfig: 1.7.2 -> 1.7.3
Date: Thu, 01 Jul 2021 20:53:41 +0000
Message-ID: <127633.r697646487@nixpkgs.nixlore.dev>
In-Reply-To: <127633@nixpkgs.nixlore.dev>
References: <127633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127633#pullrequestreview-697646487
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/127633

2 packages marked as broken and skipped:
ofp webbrowser

2 packages failed to build:
koboredux linuxPackages.odp-dpdk

74 packages built:
ahoviewer aj-snapshot audiality2 carla clight picom diffoscope faust2jack faust2jaqt faustPhysicalModeling faustStk ffado fileshelter flowblade giada jack1 jack2 jackmix_jack1 koboredux-free libconfig libguestfs libguestfs-with-appliance libtoxcore libtoxcore-new libtoxcore_0_1 littlegptracker lsp-plugins ltc-tools luppp lxqt.compton-conf magnetophonDSP.CharacterCompressor magnetophonDSP.CompBus magnetophonDSP.ConstantDetuneChorus magnetophonDSP.LazyLimiter magnetophonDSP.MBdistortion magnetophonDSP.RhythmDelay magnetophonDSP.VoiceOfFaust magnetophonDSP.faustCompressors magnetophonDSP.pluginUtils magnetophonDSP.shelfMultiBand mar1d mlt mooSpace neocomp nntp-proxy octavePackages.audio pulseeffects-legacy pulseeffects-pw python38Packages.guestfs python38Packages.mlt python39Packages.guestfs python39Packages.mlt qradiolink qtox ratox shairport-sync shotcut siril sonic-pi soundtracker sslh tambura tetraproc toxic toxprpl toxvpn tuxguitar umurmur utox vagrant webcamoid xob yabar yabar-unstable
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
