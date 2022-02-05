From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: switch to ffmpeg_5
Date: Sat, 05 Feb 2022 12:09:53 +0000
Message-ID: <156705.c1030610489@nixpkgs.nixlore.dev>
In-Reply-To: <156705@nixpkgs.nixlore.dev>
References: <156705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156705#issuecomment-1030610489
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My naive grep shows that at least the following ~220 attributes use ffmpeg directly. Trying to build them against `staging-next` I see avcodec-related build failures in:
- [ ] PPSSPP
- [ ] acoustidFingerprinter
- [ ] alephone
- [ ] amarok (via qt515.qtwebengine depend)
- [ ] ardour (via harvid depend)
- [ ] attract-mode
- [ ] audacious
- [ ] baresip
- [ ] bino3d
- [ ] blender
- [ ] bombono
- [ ] cantata
- [ ] ccextractor
- [ ] citra
- [ ] clipgrab (via qt515.qtwebengine depend)
- [ ] devede (via mplayer depend)
- [ ] diffoscope (via openjxf15 depend)
- [ ] digikam (via libsForQt5.libqtav depend)
- [ ] dolphin-emu (and variants)
- [ ] electricsheep
- [ ] flowblade (via mlt depend)
- [ ] gnash
- [ ] guvcview
- [ ] harvid
- [ ] hedgewars
- [ ] hydron
- [ ] k3b
- [ ] kid3
- [ ] liblinphone (via mediastreamer depend)
- [ ] lightspark
- [ ] mediastreamer
- [ ] mixxx
- [ ] mlt
- [ ] moc
- [ ] mplayer
- [ ] musikcube
- [ ] musly
- [ ] obs-studio
- [ ] openboard
- [ ] openjfx
- [ ] openjfx11
- [ ] openjfx15
- [ ] openrw
- [ ] oven-media-engine
- [ ] ovito
- [ ] pangolin
- [ ] paraview
- [ ] pcsxr
- [ ] performous
- [ ] pianobar
- [ ] pulseaudio-modules-bt
- [ ] qmmp
- [ ] qmplay2
- [ ] qstopmotion
- [ ] qtox
- [ ] replay-sorcery
- [ ] retroarchBare
- [ ] sdrangel
- [ ] shotcut (via mlt depend)
- [ ] simplescreenrecorder
- [ ] spek
- [ ] squeezelite
- [ ] stepmania
- [ ] survex
- [ ] tenacity
- [ ] timg
- [ ] ultrastardx
- [ ] unpaper
- [ ] untrunc
- [ ] vbam
- [ ] wf-recorder
- [ ] wlroots
- [ ] wxSVG
- [ ] xine-lib
- [ ] xjadeo
- [ ] zoneminder
