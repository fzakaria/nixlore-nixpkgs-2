From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack2: 1.9.17 -> 1.9.19
Date: Sat, 14 Aug 2021 20:14:44 +0000
Message-ID: <133933.c898954292@nixpkgs.nixlore.dev>
In-Reply-To: <133933@nixpkgs.nixlore.dev>
References: <133933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133933#issuecomment-898954292
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133933` at f36def80 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- impressive
- odpdown
- termplay
- vdrPlugins.xineliboutput

  1091 packages skipped due to time constraints:

- CHOWTapeModel
- MIDIVisualizer
- MMA
- SDL_mixer
- Sylk
- _1oom
- _20kly
- a2jmidid
- abbaye-des-morts
- abuse
- ...

  24 packages built successfully:

- SDL2_mixer
- alsa-plugins
- alsa-plugins-wrapper
- baudline
- castty
- diopser
- ebumeter
- fluidsynth
- fluidsynth_1
- gst_all_1.gst-plugins-good
- jaaa
- jack_capture
- jackmeter
- japa
- libjack2
- libsoundio
- pipewire_0_2
- renoise
- rtaudio
- rtmidi
- timidity
- zita-ajbridge
- zita-at1
- zita-njbridge

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/misc/jackaudio/default.nix:29:3:
```
   |
29 |   name = "${prefix}jack2-${version}";
   |   ^
```
Near pkgs/misc/jackaudio/default.nix:30:3:
```
   |
30 |   version = "1.9.19";
   |   ^
```
