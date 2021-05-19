From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: configuration-common.nix -> overrides.nix
Date: Wed, 19 May 2021 11:15:49 +0000
Message-ID: <123647.c844002688@nixpkgs.nixlore.dev>
In-Reply-To: <123647@nixpkgs.nixlore.dev>
References: <123647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123647#issuecomment-844002688
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also am sceptical. I can sympathize with the idea, but I'm not convinced that moving files around is worth it. Renaming it to overrides arguably makes the situation worse as all `configuration-*` files contain overrides and not all of them belong in `configuration-common.nix`.

Also this would break the little documentation we have at the moment for no real gain. Every language ecosystem is domain specific and will require some getting used to and I think improving our documentation will help that more than renaming files.

I'm still open to renaming `configuration-common.nix` at some point, since the disambiguation from `configuration-nix.nix` could be better tbh. I'd propose holding up on cosmetic changes though until we have the documentation properly in the manual again and a plan how to deal with the resulting outdated youtube tutorials we'd have (currently they are the main documentation on unbreaking haskell packages as far as I am aware).
