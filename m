From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Sun, 14 May 2023 07:04:31 +0000
Message-ID: <215561.c1546825723@nixpkgs.nixlore.dev>
In-Reply-To: <215561@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#issuecomment-1546825723
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

faustStk does build with the latest faust, https://github.com/NixOS/nixpkgs/pull/231700

Result of `nixpkgs-review pr 231700` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- faustStk

  29 packages built:

- faust
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- guitarix
- kapitonov-plugins-pack
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.VoiceOfFaust
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura
- zrythm

Ping @GabrielDougherty @geri1701 @K900 @ajs124 @olafklingt
