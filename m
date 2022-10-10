From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquidsoap: no gstreamer packages are available
Date: Mon, 10 Oct 2022 23:42:37 +0000
Message-ID: <195411.c1273916296@nixpkgs.nixlore.dev>
In-Reply-To: <195411@nixpkgs.nixlore.dev>
References: <195411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195411#issuecomment-1273916296
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would you expect to come out if that liquidsoap script? I'm working on a script but get:

```
2022/10/11 01:40:58 >>> LOG START
2022/10/11 01:40:55 [main:3] Liquidsoap 2.1.2
2022/10/11 01:40:55 [main:3] Using: graphics=5.1.2 bytes=[distributed with OCaml 4.02 or above] posix-time2=2.0.0 pcre=7.5.0 sedlex=2.5 menhirLib=20220210 curl=0.9.2 uri=4.2.0 dtools=0.4.4 duppy=0.9.2 cry=0.6.7 mm=0.8.1 xmlplaylist=0.1.5 lastfm=0.3.3 ogg=0.7.3 ogg.decoder=0.7.3 vorbis=0.8.0 vorbis.decoder=0.8.0 opus=0.2.2 opus.decoder=0.2.2 speex=0.4.1 speex.decoder=0.4.1 mad=0.5.2 flac=0.3.0 flac.ogg=0.3.0 flac.decoder=0.3.0 dynlink=[distributed with Ocaml] lame=0.3.6 shine=0.2.2 gstreamer=0.3.1 frei0r=0.1.2 fdkaac=0.3.2 theora=0.4.0 theora.decoder=0.4.0 ffmpeg=1.1.6 bjack=0.1.6 alsa=0.3.0 ao=0.2.4 samplerate=0.1.6 taglib=0.3.10 ssl=0.5.11 magic=0.7.3 camomile=1.0.2 inotify=2.3 faad=0.5.1 soundtouch=0.1.9 portaudio=0.2.3 pulseaudio=0.1.5 ladspa=0.2.2 dssi=0.1.5 lilv=0.1.0 tsdl=v0.9.8 tsdl-ttf=0.3.2 tsdl-image=0.3.2 camlimages=4.2.6 camlimages.freetype=5.0.4 cohttp-lwt-unix=5.0.0 srt.constants=0.2.1 srt.types=0.2.1 srt.stubs=0.2.1 srt.stubs.locked=0.2.1 srt=0.2.1 lo=0.2.0 gd=1.0a5
2022/10/11 01:40:57 [gstreamer.loader:3] Loaded GStreamer 1.20.3 0
2022/10/11 01:40:57 [clock:3] Using native (high-precision) implementation for latency control
2022/10/11 01:40:58 [frame:3] Using 44100Hz audio, 25Hz video, 44100Hz main.
2022/10/11 01:40:58 [frame:3] Video frame size set to: 1280x720
2022/10/11 01:40:58 [frame:3] Frame size must be a multiple of 1764 ticks = 1764 audio samples = 1 video samples.
2022/10/11 01:40:58 [frame:3] Targeting 'frame.duration': 0.04s = 1764 audio samples = 1764 ticks.
2022/10/11 01:40:58 [frame:3] Frames last 0.04s = 1764 audio samples = 1 video samples = 1764 ticks.
2022/10/11 01:40:58 [sandbox:3] Could not find binary bwrap, disabling sandboxing.
2022/10/11 01:40:58 [video.converter:3] Using preferred video converter: ffmpeg.
2022/10/11 01:40:58 [audio.converter:3] Using samplerate converter: libsamplerate.
2022/10/11 01:40:58 [harbor:3] Adding handler for 'GET /test' on port 8000
2022/10/11 01:40:58 [video.text:3] Using camlimages implementation
2022/10/11 01:40:58 [clock.main:3] Streaming loop starts in auto-sync mode
2022/10/11 01:40:58 [clock.main:3] Delegating synchronisation to CPU clock
2022/10/11 01:40:58 [encoder.gstreamer:2] [audio_src] Error: Internal data stream error.
2022/10/11 01:40:58 [encoder.gstreamer:2] [queue0] Error: Internal data stream error.
```

Would be nice to see a test case of it working properly
