From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv/check-meta: description may not end in period
Date: Sat, 15 May 2021 13:29:44 +0000
Message-ID: <123015.c841659404@nixpkgs.nixlore.dev>
In-Reply-To: <123015@nixpkgs.nixlore.dev>
References: <123015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123015#issuecomment-841659404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn https://github.com/NixOS/cabal2nix/blob/e18310f2eae5d2d7b73512b0b75396224fbf76ca/src/Distribution/Nixpkgs/Haskell/FromCabal/Normalize.hs#L36 looks like dots are only removed from the end if there is at most one dot in the description. I see no reason for that restriction.
