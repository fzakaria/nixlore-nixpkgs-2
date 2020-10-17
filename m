From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-lib: Create flipped version of haskell-lib
Date: Sat, 17 Oct 2020 14:15:20 +0000
Message-ID: <100732.c711011058@nixpkgs.nixlore.dev>
In-Reply-To: <100732@nixpkgs.nixlore.dev>
References: <100732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100732#issuecomment-711011058
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that example is convincing.

I really like the `foldEndo` thing. That's the first time, that I like nix list not having parens.

I think in general I am in favor of generating less code. So I have slight preference to the `//` approach, but I don‘t know if it's worth rewriting it now.

The remaining question is, do we even want functions that can‘t be flipped in the flipped attrSet? 

To be honest I wouldn‘t be surprised if @peti had some more concrete opinions about it, so we probably should wait a while for him to answer.
