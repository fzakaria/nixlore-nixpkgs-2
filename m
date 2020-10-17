From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-lib: Create flipped version of haskell-lib
Date: Sat, 17 Oct 2020 14:22:23 +0000
Message-ID: <100732.c711019405@nixpkgs.nixlore.dev>
In-Reply-To: <100732@nixpkgs.nixlore.dev>
References: <100732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100732#issuecomment-711019405
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think in general I am in favor of generating less code. So I have slight preference to the `//` approach, but I don‘t know if it's worth rewriting it now.

If it's best, it shouldn't take more than a few minutes tweaking the script.

> The remaining question is, do we even want functions that can‘t be flipped in the flipped attrSet?

I'd like them in there because it means one only has to import `haskell.lib.flipped` to get everything useful, instead of `haskell.lib // haskell.lib.flipped`. It does make me think that `flipped` isn't the most precise name, as it's really "drv-as-last-parameter", this just happens to be a flip in every function so far. I'm not fussed at all about the precise logistics though.

> To be honest I wouldn‘t be surprised if @peti had some more concrete opinions about it, so we probably should wait a while for him to answer.

Absolutely, I'm in no hurry at all.
