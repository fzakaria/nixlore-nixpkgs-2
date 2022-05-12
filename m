From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix -qt build
Date: Thu, 12 May 2022 07:48:08 +0000
Message-ID: <172451.c1124646621@nixpkgs.nixlore.dev>
In-Reply-To: <172451@nixpkgs.nixlore.dev>
References: <172451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172451#issuecomment-1124646621
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Built locally including libreoffice-still and libreoffice-fresh?

-qt builds (and runs) locally. -fresh and -still are currently building (which takes *forever* on my hardware).

> I agree that this reduces the amount of Qt hacks (manually editing includes is not clean either), so if it doesn’t break what works, I am fine with it. (Feel free to
> self-merge)

OK.

> I am not exactly happy with the fact that nixpkgs-fmt makes the argument list a few screens long, but apparently someone tries to run nixpkgs-fmt from time
> to time anyway, so eventually this ladder will sneak in, and it can as well be now.

I don’t particularly like the “one argument per line” aspect of nixpkgs-fmt, but I definitely dislike it less than having style discussions based on preference. IMHO, an ugly standard formatter is still better than not having one.

Will wait for the builds to finish here and then merge if otherwise OK. Thank you for reviewing!
