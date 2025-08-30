From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: let nautilus show audio/video properties
Date: Sat, 30 Aug 2025 23:07:59 +0000
Message-ID: <198617.c3239596392@nixpkgs.nixlore.dev>
In-Reply-To: <198617@nixpkgs.nixlore.dev>
References: <198617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198617#issuecomment-3239596392
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why yet, but this patch seems to cause pulseaudio to fail creating a gstreamer capsfilter in nixos 22.11: https://github.com/NixOS/nixpkgs/issues/203919
> [...]
> After too much debugging, I eventually found that on nixos-22.11, pulseaudio.service starts the _unwrapped_ binary:
> [...]
> This is a regression compared to nixos-22.05 [which runs the _wrapped_ binary]:

For the archive, the regression I thought was due to this PR was due to pulseaudio, and it was fixed in c26ff1ed9badf9ec4e5c572a755985360f682010.
