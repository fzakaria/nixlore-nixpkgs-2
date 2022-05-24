From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: remove dropin.cache files
Date: Tue, 24 May 2022 18:08:22 +0000
Message-ID: <174239.c1136277157@nixpkgs.nixlore.dev>
In-Reply-To: <174239@nixpkgs.nixlore.dev>
References: <174239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174239#issuecomment-1136277157
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also interested in knowing how much of a slowdown not having the cache files actually is.

It's probably more of a slowdown to not have and not be allowed to write it than just to not have it.

I don't think anyone has ever tried to benchmark the Twisted plugin system in a nixpkgs-like Python environment (which is very different from most non-nixpkgs Python environments - eg those created by Debian for system Python or by using virtualenv).

So - dunno.  It could well be that the best thing for nixpkgs would be a way to just turn off the caching completely.
