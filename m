From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlines: init at 0.7.2
Date: Thu, 01 Dec 2022 17:20:04 +0000
Message-ID: <197501.c1334100770@nixpkgs.nixlore.dev>
In-Reply-To: <197501@nixpkgs.nixlore.dev>
References: <197501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197501#issuecomment-1334100770
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I have tested again with nix-review. This time no crashes but videos would still not play at all.
```
** (headlines:109595): CRITICAL **: 18:18:46.488: Error from element /GstPlayBin:playbin/GstPlaySink:playsink/GstBin:abin/GstPulseSink:pulsesink2: The stream is in the wrong format.
The stream is in the wrong format.
../gst-libs/gst/audio/gstaudiobasesink.c(1117): gst_audio_base_sink_wait_event (): /GstPlayBin:playbin/GstPlaySink:playsink/GstBin:abin/GstPulseSink:pulsesink2:
Sink not negotiated before eos event.
```
