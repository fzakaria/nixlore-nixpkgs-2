From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2021-11-09
Date: Sun, 28 Nov 2021 13:05:01 +0000
Message-ID: <146915.c981082304@nixpkgs.nixlore.dev>
In-Reply-To: <146915@nixpkgs.nixlore.dev>
References: <146915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146915#issuecomment-981082304
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I pushed another version, which prefers `pactl` from `$PATH`, then falls back the one provided by `pulseaudio`.

> In my case, I am using PipeWare. So while I have full PulseAudio compatibility, I don't have pactl in my PATH (I could include it though).

Note you can't test this with PipeWire, as it's very specific to `pulseaudio`, and requires more than just a pulseaudio-like interface to play sound to.
