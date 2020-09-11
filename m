From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Fri, 11 Sep 2020 19:15:07 +0000
Message-ID: <89793.c691268297@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-691268297
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably out of scope for now anyway but just a note that binutils 2.35 was branched off last weekend, with a release expected in 2 weeks time.

For info, binutils 2.35 released on July 24th.
Since we're quite far behind (I'm experiencing problems with current elfutils in nixpkgs and our binutils 2.31.1 with [compressed debuginfos](https://sourceware.org/bugzilla/show_bug.cgi?id=23919) :/) I would actually prefer to merge this as is in a few weeks when Hydra gets a bit more free time if this looks ready... But if the point is to save compilation time by grouping basic blocs together and deal with problems later going straight with 2.35 might make sense. I don't know.
(Well, I guess it's more about the binutils incompatibilities between 2.31 and 2.32+ that have been annoying, so if we make that step then another later update should be less painful? I wasn't around for previous binutils bumps)
