From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nice to have: armv7l-linux binary GHC in 9.2 or 9.4 series
Date: Mon, 26 Sep 2022 19:34:30 +0000
Message-ID: <193058.c1258523310@nixpkgs.nixlore.dev>
In-Reply-To: <193058@nixpkgs.nixlore.dev>
References: <193058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193058#issuecomment-1258523310
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, how far did previous efforts at building `ghc` with `hostPlatform!=buildPlatform` get?

Unless there's some sort of enormous obstacle there, I think that's the most attractive long term solution.  Then we could treat `ghc` the way we treat `gcc` in the `bootstrap-files` tarball -- cross-compile the seed compiler from whatever platforms Hydra supports.

IMHO in the long run this is the only sustainable strategy for nixpkgs to deal with compilers that are written in their own language.
