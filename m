From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 11 Apr 2022 17:55:22 +0000
Message-ID: <168213.c1095356282@nixpkgs.nixlore.dev>
In-Reply-To: <168213@nixpkgs.nixlore.dev>
References: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213#issuecomment-1095356282
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately it seems that GHC HQ's powerpc builders broke or were decomissioned some time after 8.6.5, so we can't bootstrap anything after 8.10.7 (GHC only supports the previous two major releases for bootstrapping).

With this commit ghc 8.10.7 built without any problems (compiled by 8.6.5).

> We can establish a chain for now, i.e. build ``ghc902`,` `ghc922` and `ghcHEAD` using `ghc8107` (not binary!) on `powerpc64le-linux` for now — that'll work, but be annoying as it requires building two full GHCs.

I'm trying these now.
