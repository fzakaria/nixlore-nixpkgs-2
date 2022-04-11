From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove supported, replace with flakeExposed
Date: Mon, 11 Apr 2022 20:27:01 +0000
Message-ID: <168316.c1095532888@nixpkgs.nixlore.dev>
In-Reply-To: <168316@nixpkgs.nixlore.dev>
References: <168316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168316#issuecomment-1095532888
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i686 is unclear to me, as the meaning is unclear to me.

From the comment I always interpret it as “binary cache is available”. The problem is that this file is basically only used to determine the systems available via the `nixpkgs` flake which makes this criterium even more bizarre. I think eventually another list “native stdenv available” should be added gating `systems` in the flake as that would have any useful impact.

> BTW, is aarch64-darwin really still not on any of these tiers?

RFC 0046 still lists it as Tier 7 and as I understand it, there would need to be an RFC to promote it. (That would be a formality of course as it is indeed de facto higher already.)
