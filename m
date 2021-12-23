From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update alsa packages
Date: Thu, 23 Dec 2021 16:55:03 +0000
Message-ID: <151357.r839502849@nixpkgs.nixlore.dev>
In-Reply-To: <151357@nixpkgs.nixlore.dev>
References: <151357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151357#pullrequestreview-839502849
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested compiling alsa-utils and `pkgsCross.aarch64-multiplatform.alsa-utils` but couldn't test running because of (i assume) mismatched system lib versions
```
./result/bin/speaker-test -t wav -c 6

speaker-test 1.2.6

Playback device is default
Stream parameters are 48000Hz, S16_LE, 6 channels
WAV file(s)
ALSA lib pcm.c:2576:(snd_pcm_open_conf) Unknown field libs
Playback open error: -22,Invalid argument
```

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
