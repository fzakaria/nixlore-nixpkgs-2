From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Tue, 03 Aug 2021 09:54:58 +0000
Message-ID: <120577.r721005458@nixpkgs.nixlore.dev>
In-Reply-To: <120577@nixpkgs.nixlore.dev>
References: <120577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577#pullrequestreview-721005458
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I wanted to try SRT support in OBS and found out that it's not supported on NixOS. [Debian has recently enabled SRT support](https://salsa.debian.org/multimedia-team/ffmpeg/-/blob/3befb2efc4b9ef77b8ab9501f6e6269e489b670b/debian/rules#L60) too ([commit](https://salsa.debian.org/multimedia-team/ffmpeg/-/commit/929ea375e1a52f088ea8825530fa173764a01e47)), so if I can vote, I'm for enabling SRT support  by default. I think that increasing the closure size by 5.7 MiB is acceptable.
