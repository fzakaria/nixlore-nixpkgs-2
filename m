From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: build with meson
Date: Sun, 04 Dec 2022 17:05:51 +0000
Message-ID: <201379.r1203682362@nixpkgs.nixlore.dev>
In-Reply-To: <201379@nixpkgs.nixlore.dev>
References: <201379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201379#pullrequestreview-1203682362
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me on NixOS.

I would suggest changing `ffmpeg` to `ffmpeg_5` in this PR to avoid issues like these: 
https://github.com/mpv-player/mpv/issues/7326

Reviewed-by: Philipp-M <Philipp-M@users.noreply.github.com>
