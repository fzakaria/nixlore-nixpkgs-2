From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] haskellPackages: update stackage and hackage
Date: Thu, 23 Sep 2021 14:48:18 +0000
Message-ID: <138596.c925886485@nixpkgs.nixlore.dev>
In-Reply-To: <138596@nixpkgs.nixlore.dev>
References: <138596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138596#issuecomment-925886485
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When working on/with the branch, you probably should base everything against de37be3 where there's still binary cache (for `cabal2nix-unstable` etc.).

I want to put off the rebuild until #139176 is merged, so no rebuild time goes to waste, since that will cause another set rebuild.
