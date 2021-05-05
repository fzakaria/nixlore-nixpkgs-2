From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix: unbreak
Date: Wed, 05 May 2021 17:24:17 +0000
Message-ID: <121668.c832871924@nixpkgs.nixlore.dev>
In-Reply-To: <121668@nixpkgs.nixlore.dev>
References: <121668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121668#issuecomment-832871924
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, we can't pin ref-tf to < 0.5 since it is part of stackage already (maybe hnix should be added to stackage again…). Thus I've backported [haskell-nix/hnix#918](https://github.com/haskell-nix/hnix/pull/918) which fixes the issue.

No, sorry, it not seem possible in thee near future. & please don't contribute it, project is not ready NOR in backwards support stage while Stackage is created & designed for stable projects. If HNix is on Stackage - because of big breakages & current slow cadence - maintaining HNix in Stackage & Nixpkgs would be a headache to all 3.

I can not promise Stackage stability, we can not even promise Hackage-Nixpkgs stability, at least because `hnix-store-core` has infra of very rigid code that hammered with nails to `cryptohash-sha512` which is a sinking ship abandoned by captain https://github.com/haskell-hvr/cryptohash-sha512/pull/5, since nor I nor other managed to change the code infra - I already tried to rewrite that part several times, but so far was not able to replace it, do what is possible.
