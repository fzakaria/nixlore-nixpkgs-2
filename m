From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio-dlna: unstable-2017-11-01 -> unstable-2021-11-09
Date: Sun, 21 Nov 2021 19:59:09 +0000
Message-ID: <146915.c974885047@nixpkgs.nixlore.dev>
In-Reply-To: <146915@nixpkgs.nixlore.dev>
References: <146915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146915#issuecomment-974885047
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pulseaudio-dlna` picks `pactl` from `$PATH`. We could prefix `$PATH` to add it, but this hasn't changed in this PR - maybe there's valid reasons we don't hardcode this (as people might use different flavours of `pulseaudio`, and `pactl` should use the right one).

Yeah, but I think packages should be as hermetic as possible. Specially if this is something that seems to be not optional.

In my case, I am using PipeWare. So while I have full PulseAudio compatibility, I don't have `pactl` in my `PATH` (I could include it though).

But anyway, this is just my vision. Some other reviewer may have theirs. I am fine either way.
