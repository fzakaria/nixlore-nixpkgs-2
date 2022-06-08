From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Wed, 08 Jun 2022 06:10:58 +0000
Message-ID: <140777.c1149502952@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#issuecomment-1149502952
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current status:
```
checking for ocaml posix-time2 module... Not found.
checking for ocaml curl module >= 0.9.2... requires version >= 0.9.2 found 0.9.1.
checking for ocaml memtrace module... Not found.
checking for ocaml mem_usage module... Not found.
checking for ocaml lastfm module >= 0.3.0... lastfm needs xmlplaylist curl
checking for ocaml osx-secure-transport module... Not found.
checking for ocaml tsdl-ttf module... Not found.
checking for ocaml tsdl-image module >= 0.3.2... Not found.
checking for ocaml cohttp-lwt-unix module... Not found.
checking for ocaml prometheus-app module... Not found.
checking for ocaml winsvc module... Not found.
```

```
* Liquidsoap
   - version           : 2.0.5

 * Supported input formats
   - MP3               : yes
   - AAC               : yes
   - FFmpeg            : yes
   - Flac (native)     : yes
   - Flac (ogg)        : yes
   - Lastfm            : no (requires lastfm)
   - Opus              : yes
   - Speex             : yes
   - Theora            : yes
   - Vorbis            : yes
   - XML playlists     : yes

 * Supported output formats
   - FDK-AAC           : yes
   - FFmpeg            : yes
   - MP3               : yes
   - MP3 (fixed-point) : yes
   - Opus              : yes
   - SPEEX             : yes
   - Theora            : yes
   - Vorbis            : yes

 * Tags
   - charset detection : yes
   - Taglib (ID3 tags) : yes
   - Vorbis            : yes

 * Input / output
   - ALSA              : yes
   - AO                : yes
   - FFmpeg            : yes
   - Icecast/Shoutcast : yes
   - GStreamer         : yes
   - JACK              : yes
   - OSS               : yes
   - Portaudio         : yes
   - Pulseaudio        : yes
   - SRT               : yes

 * Audio manipulation
   - FFmpeg            : yes
   - LADSPA            : yes
   - Lilv              : yes
   - Samplerate        : yes
   - SoundTouch        : yes

 * Video manipulation
   - camlimages        : yes
   - FFmpeg            : yes
   - frei0r            : yes
   - SDL-image         : no (requires tsdl-image)
   - SDL-ttf           : no (requires tsdl-ttf)

 * MIDI manipulation
   - DSSI              : yes

 * Visualization
   - GD                : yes
   - Graphics          : yes
   - SDL               : yes

 * Additional libraries
   - http requests     : no (requires curl)
   - FFmpeg filters    : yes
   - FFmpeg devices    : yes
   - dynlink           : yes
   - inotify           : yes
   - lastfm            : no (requires lastfm)
   - lo                : yes
   - magic             : yes
   - memtrace          : no (requires memtrace)
   - mem_usage         : no (requires mem_usage)
   - SecureTransport   : no (requires osx-secure-transport)
   - ssl               : yes
   - posix-time2       : no (requires posix-time2)
   - windows service   : no (requires winsvc)
   - yojson            : yes

 * Monitoring
   - Prometheus        : no (requires prometheus-app)
```

it not finding posix-time2 is quite surprising, if anyone has an idea of why please chime in.
I'll update curl and take one last look at packaging the tsdl stuff
