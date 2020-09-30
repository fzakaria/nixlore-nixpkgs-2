From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.fontbhlucidatypewriter100dpi: gentoo says it's public domain, nixpkgs says it's unfree - who's right?
Date: Wed, 30 Sep 2020 06:24:38 +0000
Message-ID: <99014.c701183855@nixpkgs.nixlore.dev>
In-Reply-To: <99014@nixpkgs.nixlore.dev>
References: <99014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99014#issuecomment-701183855
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came up while I was working on converting core X11 fonts to newer formats.
Before distributing modifications which we are not allowed to make I checked what the actual license was and discovered many fonts were actually proprietary with only a permission to "use" or "display" and distribution given to the X.org.

Regarding lucidatypewriter, the [source code](https://gitlab.freedesktop.org/xorg/font/bh-lucidatypewriter-75dpi/-/blob/master/COPYING) doesn't contain any license information except a copyright notice, from which I assumed the author reserved all their rights. I don't know where gentoo is getting that information. I'll try asking around.
