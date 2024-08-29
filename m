From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Thu, 29 Aug 2024 21:51:25 +0000
Message-ID: <256296.c2319094852@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-2319094852
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreeing with you @zimbatm. I'd be fine with merging this in principle, but I'd like to see:
- Since this is clearly not something internal, we should have documentation and tests
- We should either mark this as experimental, to reserve the right to change it in the future, give some more thought on what the interface should be, and/or make sure the interface can be evolved in the future. In particular, it might make more sense to always give the licenses as a list of SPDX identifiers, instead of the somewhat arbitrary format of `meta.license`.
