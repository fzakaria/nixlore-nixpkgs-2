From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uhd: build with utils by default
Date: Fri, 06 Oct 2023 09:56:46 +0000
Message-ID: <258968.c1750319064@nixpkgs.nixlore.dev>
In-Reply-To: <258968@nixpkgs.nixlore.dev>
References: <258968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258968#issuecomment-1750319064
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the review! Those suggestions should now be addressed.
> 

It's my pleasure :) 

> I'm not that familiar with @ofborg. How can I instruct it to build the changed packages?

Oh that's super simple :)

@ofborg build uhd

Since this code doesn't technically change how `gnuradio{,3_{8,9}}Minimal` derivations are evaluated, I didn't ask ofborg to build them. Rather, we are only testing whether `uhd` compiles fine with all of those features enabled, and for all platforms specified in `uhd.meta`.
