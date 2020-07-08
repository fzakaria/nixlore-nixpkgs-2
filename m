From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sile: 0.10.4 -> 0.10.9
Date: Wed, 08 Jul 2020 10:57:43 +0000
Message-ID: <92152.c655445891@nixpkgs.nixlore.dev>
In-Reply-To: <92152@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152#issuecomment-655445891
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which points to where the docs should eventually go into. I think your configure script accepts this flag right? After debugging a bit, I reached the conclusion that the `CHANGELOG.md` and `README.md` are indeed installed in where `--docdir` is pointing to, but `sile.pdf` isn't, and that's because of what's in `postInstall`.

You are correct, that should be fixed: [sile/issues/919](https://github.com/sile-typesetter/sile/issues/919).

> Anyway, here's a further change that works:

Applied.

> Usually we don't have upstream maintainers involved downstream and I appreciate that. Noticing this package doesn't have any downstream NixOS maintainers, perhaps (in addition to the diff above):

Also applied, thanks.

By the way I squashed all that together in one commit, if you'd rather I broke it up by purpose I'd be happy to split it.
