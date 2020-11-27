From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-lib: Create flipped version of haskell-lib
Date: Fri, 27 Nov 2020 10:58:37 +0000
Message-ID: <100732.c734777165@nixpkgs.nixlore.dev>
In-Reply-To: <100732@nixpkgs.nixlore.dev>
References: <100732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100732#issuecomment-734777165
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely, I certainly wouldn't advocate for mixing the two.

I think where we disagree is whether this should be in nixpkgs for all downstream users. 

One potential way forward would be to deprecate the use of the current `haskell.lib` in nixpkgs, and switch over to the flipped set. There are not *that* many uses over the whole package set.
