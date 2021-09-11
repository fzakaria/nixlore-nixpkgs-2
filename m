From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc{901,921}: use hlint_3_3_4 instead of hlint_3_3_1
Date: Sat, 11 Sep 2021 01:56:13 +0000
Message-ID: <137334.c917317946@nixpkgs.nixlore.dev>
In-Reply-To: <137334@nixpkgs.nixlore.dev>
References: <137334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137334#issuecomment-917317946
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for updating this.

I tried this locally and found basically what you're saying.  

`haskell.packages.ghc901.hlint` now works with this PR, although dependencies for `haskell.packages.ghc921.hlint` still don't compile.  Although this is still an improvement, since the old `hlint_3_3_1` doesn't even exist anymore.

Feel free to send a follow-up PR if you're interested in getting `hlint` working with ghc921.  We really don't have many people fixing things up in the newer GHCs here in nixpkgs.
