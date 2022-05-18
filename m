From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jl: 0.0.5 -> 0.1.0
Date: Wed, 18 May 2022 13:21:18 +0000
Message-ID: <173448.c1130010888@nixpkgs.nixlore.dev>
In-Reply-To: <173448@nixpkgs.nixlore.dev>
References: <173448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173448#issuecomment-1130010888
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This LGTM, let's hope that the current `haskell-updates` PR doesn't mess with this!

I don't think it can, because this isn't a reexport of something in `haskellPackages`, because `jl` wasn't on Hackage until yesterday and wasn't on Stackage until today.

It will be in `haskellPackages` eventually, and we should then remove this derivation and use the one in `haskellPackages`. I'll look out for that and try to take care of it.

> @neilmayhew You may want to add yourself as a maintainer to `jl` if you are interested in keeping it working going forward.

Thanks for the suggestion. I think this is going to be relatively short-lived, however, because of the above, so I won't add to the churn by adding myself.
