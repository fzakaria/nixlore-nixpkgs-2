From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Mon, 06 Sep 2021 18:20:31 +0000
Message-ID: <135840.c913801225@nixpkgs.nixlore.dev>
In-Reply-To: <135840@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840#issuecomment-913801225
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please understand that there's value in keeping a language or library simple, for learning, understanding and more importantly in the case of a C++ implementation, reproducibility of the Nix language itself.

I firmly believe that in over 99% of use cases, either native string interpolation will do or you can work with functions from attrset to string; plain function application instead of sprintf. This is the real reason why lib doesn't have an sprintf and I believe we are better off without it.

> we would also commit ourself to boost for eternity.

And if we accept a standalone variation into Nix, we're committed to a buggy and incomplete implementation for eternity. Reproducibility of the language across Nix versions is essential.

I will unsubscribe this thread. My apologies.
