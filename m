From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] libsndfile: 1.0.30 -> 1.0.31
Date: Sat, 14 Aug 2021 15:12:46 +0000
Message-ID: <134004.c898906316@nixpkgs.nixlore.dev>
In-Reply-To: <134004@nixpkgs.nixlore.dev>
References: <134004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134004#issuecomment-898906316
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134004` at c39b79e0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  82 packages marked as broken and skipped:

- airtame
- ams-lv2
- artyFX
- attract-mode
- betaflight-configurator
- blastem
- bless
- devede
- dockbarx
- dvd-slideshow
- exodus
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- forge
- globulation2
- gmtk
- gnome_mplayer
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- gopro
- grass
- gtkd
- hydrus
- impressive
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- libvmi
- mame
- natron
- obs-ndi
- odpdown
- openems
- openrw
- pcsxr
- processing
- pulseeffects-legacy
- pulseeffects-pw
- python38Packages.caffe
- python38Packages.foxdot
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.caffe
- python39Packages.foxdot
- python39Packages.python-csxcad
- python39Packages.python-openems
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
- ring-daemon
- sonic-pi
- split2flac
- spotifywm
- spring
- springLobby
- stepmania
- termplay
- tilix
- tvheadend
- twinkle
- vbam
- vcs
- vp
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xsw
- zandronum
- zgv

  3 packages failed to build:

- libsForQt512.prison <https://gist.github.com/e96af08d35486382f3484cd89b71a21e>
- ocenaudio <https://gist.github.com/da8c3a0d8bc1d74b2efb476bc7f54ae5>
- vcv-rack <https://gist.github.com/1370cc51892e49ce7b0b774b4bafd970>

  2391 packages skipped due to time constraints:

- CHOWTapeModel
- EmptyEpsilon
- MIDIVisualizer
- MMA
- SDL2_gfx
- SDL_Pango
- SDL_gpu
- SDL_net
- SDL_sound
- SDL_stretch
- ...

  67 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_mixer
- SDL2_net
- SDL2_ttf
- SDL_gfx
- SDL_image
- SDL_mixer
- SDL_ttf
- accuraterip-checksum
- aubio
- blueman
- chromaprint
- directfb
- ffmpeg (ffmpeg_4)
- fluidsynth
- gsound (gnome.gsound)
- libcanberra-gtk2 (gnome2.libcanberra-gtk2)
- gst_all_1.gst-libav
- jack2
- jack_oscrolloscope
- libao
- libbs2b
- libcanberra (libcanberra_kde)
- libcanberra-gtk3
- libjack2
- libmikmod
- libpulseaudio (libpulseaudio-vanilla)
- libsForQt5.knotifications (libsForQt515.knotifications ,plasma5Packages.knotifications)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.phonon (libsForQt515.phonon ,plasma5Packages.phonon)
- libsForQt5.prison (libsForQt515.prison ,plasma5Packages.prison)
- libsForQt512.phonon
- libsForQt514.knotifications
- libsForQt514.kwallet
- libsForQt514.phonon
- libsForQt514.prison
- libsamplerate
- libsndfile
- lilv
- lv2
- miniaudicle
- ncspot
- openal (openalSoft)
- pantheon.elementary-notifications
- pcaudiolib
- pipewire_0_2
- portaudio
- pulsemixer
- python38Packages.pyaudio
- youtube-dl (python38Packages.youtube-dl)
- qrencode
- rtaudio
- rtmidi
- rubberband
- sbc
- smpeg
- smpeg2
- soapyaudio
- sratom
- suil (suil-qt4)
- talentedhack
- twolame
- vamp-plugin-sdk
- vorbis-tools
- xine-lib

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134004` at c39b79e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  53 packages marked as broken and skipped:

- airtame
- attract-mode
- blastem
- clickshare-csc1
- dockbarx
- dvd-slideshow
- epsxe
- ffmpeg_2
- ffmpeg_2_8
- ffmpeg_3
- ffmpeg_3_4
- gnash
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- googleearth-pro
- grass
- hydrus
- impressive
- jboss
- keyfinder
- libav
- libav_0_8
- libav_11
- libav_12
- libgroove
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- natron
- odpdown
- openrw
- oven-media-engine
- pcsxr
- pig
- ring-daemon
- spark
- stepmania
- termplay
- tvheadend
- twinkle
- vdrPlugins.markad
- vdrPlugins.vaapidevice
- vdrPlugins.xineliboutput
- vp
- xfce.xfce4-dockbarx-plugin
- xfce.xfce4_dockbarx_plugin
- xsw
- zgv

  1 package failed to build:

- adom <https://gist.github.com/3225207ea36c07a25610a2d614335bbd>

  3208 packages skipped due to time constraints:

- CHOWTapeModel
- DisnixWebService
- EmptyEpsilon
- MIDIVisualizer
- MMA
- SDL2_gfx
- SDL_Pango
- SDL_gpu
- SDL_sound
- SDL_stretch
- ...

  84 packages built successfully:

- SDL
- SDL2
- SDL2_image
- SDL2_mixer
- SDL2_net
- SDL2_ttf
- SDL_gfx
- SDL_image
- SDL_mixer
- SDL_net
- SDL_ttf
- accuraterip-checksum
- alsaUtils
- aubio
- baudline
- bpm-tools
- caudec
- chromaprint
- cinelerra
- crip
- darkice
- directfb
- ffmpeg (ffmpeg_4)
- fluidsynth
- fluidsynth_1
- gsound (gnome.gsound)
- libcanberra-gtk2 (gnome2.libcanberra-gtk2)
- gst_all_1.gst-libav
- gst_all_1.gst-plugins-good
- jack_capture
- jack_oscrolloscope
- libao
- libbs2b
- libcanberra (libcanberra_kde)
- libjack2
- libmikmod
- libpulseaudio (libpulseaudio-vanilla)
- libsamplerate
- libsndfile
- lilv
- lv2
- miniaudicle
- molot-lite
- ncspot
- noise-repellent
- nomachine-client
- openal (openalSoft)
- opusTools
- pcaudiolib
- pell
- pipewire
- pipewire_0_2
- plujain-ramp
- portaudio
- pulsemixer
- python38Packages.pyaudio
- python38Packages.soundfile (python38Packages.pysoundfile)
- python38Packages.scapy
- youtube-dl (python38Packages.youtube-dl)
- qrencode
- redoflacs
- renoise
- rtaudio
- rtmidi
- rubberband
- sbc
- scream
- scrolls
- smpeg
- smpeg2
- soapyaudio
- sox
- speech-denoiser
- sratom
- suil (suil-qt4)
- talentedhack
- twolame
- vamp-plugin-sdk
- vcv-rack
- viber
- vorbis-tools
- xine-lib
- zita-ajbridge
- zita-njbridge

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
