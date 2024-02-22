From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtaudio: 5.2.0 -> 6.0.1
Date: Thu, 22 Feb 2024 19:01:48 +0000
Message-ID: <245075.c1960073139@nixpkgs.nixlore.dev>
In-Reply-To: <245075@nixpkgs.nixlore.dev>
References: <245075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245075#issuecomment-1960073139
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245075` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  34 packages failed to build:

- abracadabra
- cubicsdr
- djv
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
- jacktrip
- openwebrx
- openwebrx.dist
- opl3bankeditor
- opn2bankeditor
- pothos
- python311Packages.soapysdr-with-plugins
- python312Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sigdigger
- soapyaudio
- soapysdr-with-plugins
- srsran
- suscan
- welle-io
- zrythm

  20 packages built:

- flowblade
- hikounomizu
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
- qt6Packages.mlt (yuzuPackages.mlt)
- qt6Packages.mlt.dev (yuzuPackages.mlt.dev)
- rtaudio
- sdrpp
- shotcut
- synfigstudio
- theforceengine

---

Main failure is `soapyaudio`, on which all of the radio stuff depends.
