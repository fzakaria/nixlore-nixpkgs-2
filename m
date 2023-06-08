From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: allow overriding source with hadrian
Date: Thu, 08 Jun 2023 16:42:05 +0000
Message-ID: <226200.r1470385537@nixpkgs.nixlore.dev>
In-Reply-To: <226200@nixpkgs.nixlore.dev>
References: <226200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226200#pullrequestreview-1470385537
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`finalAttrs` seems to be a little bit slower, so it seems to be a good idea to avoid it for GHC with haskell packages eval being slow already.

One thing that we also could add is a `ghcPatches` argument (to ghc and hadrian), but if you don't need it (yet) we can do it at another time. LMK what you want to do.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
