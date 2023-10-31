From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons in Telegram Desktop pixelated when using display scaling in KDE
Date: Tue, 31 Oct 2023 04:19:43 +0000
Message-ID: <239814.c1786418510@nixpkgs.nixlore.dev>
In-Reply-To: <239814@nixpkgs.nixlore.dev>
References: <239814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239814#issuecomment-1786418510
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, QT_SCREEN_SCALE_FACTORS that is set by KDE forces Qt to always act like this option is turned on.

However, if this option is not turned on, the fonts will indeed become blurry (even on my 4k display), Although not obvious. I guess it is because downsampling will cause sub-pixel rendering to completely invalid.
It may be necessary to wait for qt and telegram to support wp-fractional-scale-v1 before this problem can be truly solved.
