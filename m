From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.fontbhlucidatypewriter100dpi: gentoo says it's public domain, nixpkgs says it's unfree - who's right?
Date: Wed, 30 Sep 2020 09:10:17 +0000
Message-ID: <99014.c701265973@nixpkgs.nixlore.dev>
In-Reply-To: <99014@nixpkgs.nixlore.dev>
References: <99014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99014#issuecomment-701265973
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I asked at #xorg and they have no idea. 
I've found this [document](https://www.x.org/releases/X11R7.7/doc/xorg-docs/License.html) which contains a license agreement with B&H (the designers) for the use of the Luxi fonts but there is no mention of other B&H fonts.
My theory is that this agreement is included here because it was made directly with the (defunct) X Consortium in 2001, when Luxi was released. However the Lucida fonts are much older (1984); the agreement must have been with an older organization (MIT, [OSF](https://en.wikipedia.org/wiki/Open_Software_Foundation), whatever) and someone never bother to copy the legal notice when the font was included into X.

In any case, since licenses for Lucida are being sold by Linotype, I doubt that it's in the public domain and can be considered free, by the FSF definition of it.
