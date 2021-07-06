From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulse/alsa: No output devices detected since last update
Date: Tue, 06 Jul 2021 09:47:45 +0000
Message-ID: <128925.c874620408@nixpkgs.nixlore.dev>
In-Reply-To: <128925@nixpkgs.nixlore.dev>
References: <128925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128925#issuecomment-874620408
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


When I initially updated alsa-lib, my browser (qutebrowser) continued working, but VLC would not play any sound. I fixed it by switching back my `asound.conf` to what I had before this problem:

```
defaults.pcm.card 1
defaults.ctl.card 1
```

I'm speaking of ALSA only; without PulseAudio.
