From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: honor pulseaudioSupport
Date: Thu, 24 Mar 2022 20:41:05 +0000
Message-ID: <161017.c1078238711@nixpkgs.nixlore.dev>
In-Reply-To: <161017@nixpkgs.nixlore.dev>
References: <161017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161017#issuecomment-1078238711
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping....

Without this, the [`pulseSupport` option in `mpv`](https://github.com/NixOS/nixpkgs/blob/c2e8907d622c8a065dadacf782539c22e58d508a/pkgs/applications/video/mpv/default.nix#L61) (which it has had since mpv was first added to nixpkgs in 2013: ed05981c8a9abfbd7935387583fb0dfb265c384f) is not useful -- except on Darwin and arm32, due to platform-specific hacks.
