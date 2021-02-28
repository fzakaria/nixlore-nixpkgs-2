From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] kodi: 18.9 -> 19.0
Date: Sun, 28 Feb 2021 11:58:37 +0000
Message-ID: <105417.c787440805@nixpkgs.nixlore.dev>
In-Reply-To: <105417@nixpkgs.nixlore.dev>
References: <105417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105417#issuecomment-787440805
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't wrap my head around why/how the word is splitted, so the only quick fix I found was to set `x11Support` to false for `kodiPlainWayland`. I think the same happens for `kodiGBM`.

That's weird because passing multiple platforms to the `CORE_PLATFORM_NAME` option should be supported if I'm to believe the [Gentoo ebuild file](https://gitweb.gentoo.org/repo/gentoo.git/tree/media-tv/kodi/kodi-19.0.ebuild#n242)...
