From: "ahihi" <ahihi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC unusable on darwin when linking against `-libc++`
Date: Sun, 23 Apr 2023 04:10:22 +0000
Message-ID: <149937.c1518938249@nixpkgs.nixlore.dev>
In-Reply-To: <149937@nixpkgs.nixlore.dev>
References: <149937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149937#issuecomment-1518938249
X-GitHub-Login: ahihi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another haskell package broken by this is `tidal`. 

i am using `haskell.packages.ghc94.ghcWithPackages (p: [p.tidal])`, would anyone happen to know how to apply the patch in this case? (if it still works against GHC 9.4.4)
