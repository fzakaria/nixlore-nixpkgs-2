From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: init at unstable-2022-09-21
Date: Thu, 22 Sep 2022 07:12:50 +0000
Message-ID: <192391.c1254621567@nixpkgs.nixlore.dev>
In-Reply-To: <192391@nixpkgs.nixlore.dev>
References: <192391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192391#issuecomment-1254621567
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ ./whisper /tmp/This\ is\ an\ example\ of\ Speex\ \[EJlhYIPRE2o\].webm
100%|███████████████████████████████████████| 139M/139M [00:13<00:00, 11.1MiB/s]
/nix/store/l2vb6bg4gvkqvg02k5h8ca9iwj0fnys5-whisper-unstable-2022-09-21/lib/python3.10/site-packages/whisper/transcribe.py:70: UserWarning: FP16 is not supported on CPU; using FP32 instead
  warnings.warn("FP16 is not supported on CPU; using FP32 instead")
Detecting language using up to the first 30 seconds. Use `--language` to specify the language
Detected language: english
[00:00.000 --> 00:06.640]  This is an example of spheaks, an audio compression code x specifically tuned for the reproduction of human speech.
[00:06.640 --> 00:13.360]  This is an example of spheaks, an audio compression code x specifically tuned for the reproduction of human speech.
[00:13.360 --> 00:19.980]  This is an example of spheaks, an audio compression code x specifically tuned for the reproduction of human speech.
[00:19.980 --> 00:27.000]  This is an example of spheaks, an audio compression code x specifically tuned for the reproduction of human speech.
[00:27.000 --> 00:32.060]  This is an example of Speaks, an audio compression codex specifically tuned for the reproduction
[00:32.060 --> 00:33.680]  of human speech.
[00:33.680 --> 00:38.740]  This is an example of Speaks, an audio compression codex specifically tuned for the reproduction
[00:38.740 --> 00:40.300]  of human speech.
[00:40.300 --> 00:45.380]  This is an example of Speaks, an audio compression codex specifically tuned for the reproduction
[00:45.380 --> 00:46.960]  of human speech.
[00:46.960 --> 00:52.060]  This is an example of Speaks, an audio compression codex specifically tuned for the reproduction
[00:52.060 --> 00:53.620]  of human speech.
