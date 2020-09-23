From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskell-language-server: Add aliases with ghc version
Date: Wed, 23 Sep 2020 03:27:44 +0000
Message-ID: <98504.r494003608@nixpkgs.nixlore.dev>
In-Reply-To: <98504@nixpkgs.nixlore.dev>
References: <98504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98504#pullrequestreview-494003608
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not super familiar with `haskell-language-server`, but we have aliases for ghc, so I think it makes sense to have aliases for `haskell-language-server` as well.

It sounds like `haskell-language-server` is tied to a certain version of GHC, so it makes sense that users may want to install different versions of `haskell-language-server` all at the same time, the same way you can install different versions of GHC all at the same time.

This PR LGTM.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
