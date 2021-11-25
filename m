From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring: 23.2.1 -> 23.3.0
Date: Thu, 25 Nov 2021 18:44:45 +0000
Message-ID: <147334.c979420345@nixpkgs.nixlore.dev>
In-Reply-To: <147334@nixpkgs.nixlore.dev>
References: <147334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147334#issuecomment-979420345
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you name your commit python39Packages.keyring then ofborg will build the package automatically.
> 
> This is true of anything before the `:`.

Not really. It needs to be a package that's changed by the PR I think, which `python3Packages.keyring` "isn't" cause `python3Packages` isn't recursed into.

> I think @dotlambda wanted to just test it on both 38 and 39. Which ofborg should get a cache hit on the 39

I mostly wanted to test Darwin, but I don't like how a commit message with `python39Packages.keyring` looks.
