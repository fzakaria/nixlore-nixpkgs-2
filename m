From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Sat, 02 Jul 2022 23:00:47 +0000
Message-ID: <91218.c1172975545@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-1172975545
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two problems in `chromium` have been fixed recently https://bugs.chromium.org/p/chromium/issues/detail?id=1333304 The first will be in 105, the second hopefully soon afterwards.
> 
> There is still at least another issue regarding screencast that however is with `mutter` https://gitlab.gnome.org/GNOME/mutter/-/issues/1913 It seems to manifest itself only with specific resolutions (e.g. 3440x1440) and with programs using DMA-BUF, such as `chromium` and `obs-studio`.

I'm having the "screencast broken" problem on 3440x1440 resolution. I'm using `sway`, but also [here](https://gitlab.freedesktop.org/mesa/mesa/-/issues/6764) the problem seems to show up only with `mutter`.
