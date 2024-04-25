From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtaudio: 5.2.0 -> 6.0.1
Date: Thu, 25 Apr 2024 15:49:51 +0000
Message-ID: <245075.c2077619460@nixpkgs.nixlore.dev>
In-Reply-To: <245075@nixpkgs.nixlore.dev>
References: <245075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245075#issuecomment-2077619460
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> soft bump

Result of `nixpkgs-review pr 245075` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- yuzuPackages.mlt

  33 packages failed to build:

- abracadabra
- cubicsdr
- djv (djv-2.0.8-unstable-2021-07-31.log <https://github.com/NixOS/nixpkgs/files/15112367/djv-2.0.8-unstable-2021-07-31.log>)
- gnuradio
- gnuradio3_8
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.osmosdr.dev
- gnuradio3_9
- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- openwebrx
- openwebrx.dist
- opl3bankeditor (opl3bankeditor-1.5.1.log <https://github.com/NixOS/nixpkgs/files/15112391/opl3bankeditor-1.5.1.log>)
- opn2bankeditor (opn2bankeditor-1.3.log <https://github.com/NixOS/nixpkgs/files/15112395/opn2bankeditor-1.3.log>)
- pothos
- python311Packages.soapysdr-with-plugins
- python312Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sigdigger
- soapyaudio (soapyaudio-0.1.1.log <https://github.com/NixOS/nixpkgs/files/15112409/soapyaudio-0.1.1.log>)
- soapysdr-with-plugins
- srsran
- suscan
- welle-io
- zrythm (zrythm-1.0.0-beta.4.9.1.log <https://github.com/NixOS/nixpkgs/files/15112418/zrythm-1.0.0-beta.4.9.1.log>)

  21 packages built:

- flowblade
- hikounomizu
- jacktrip
- krita
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- mlt
- mlt.dev
- muse
- python311Packages.mlt
- python311Packages.mlt.dev
- python312Packages.mlt
- python312Packages.mlt.dev
- qt6Packages.mlt
- qt6Packages.mlt.dev
- rtaudio
- sdrpp
- shotcut
- synfigstudio
- theforceengine

---

I'm not in favour of landing this as-is, as it would still break the significant amount of RtAudio uses. If RtAudio 6.x is urgently desired, then smth like a separate `rtaudio_6` could be proposed, and the regular `rtaudio` could eventually be switched over to 6.x.

Tickets need to be raised / fixes need to be sent in the respective upstreams to make them compatible with 6.x.
