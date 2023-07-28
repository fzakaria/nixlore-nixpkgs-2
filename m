From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: splice python within python3Packages.callPackage
Date: Fri, 28 Jul 2023 21:07:36 +0000
Message-ID: <245475.c1656336493@nixpkgs.nixlore.dev>
In-Reply-To: <245475@nixpkgs.nixlore.dev>
References: <245475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245475#issuecomment-1656336493
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes my brain hurt.
> 
> I fought valiantly, but did not vanquish our foe.
> 
> But I think the issue can be narrowed down to:
> 
> https://github.com/NixOS/nixpkgs/blob/91d48bf4bdb3ae2744b86d9588dac61678a5e300/pkgs/development/interpreters/python/hooks/default.nix#L9
> 
> https://github.com/NixOS/nixpkgs/blob/91d48bf4bdb3ae2744b86d9588dac61678a5e300/pkgs/development/interpreters/python/hooks/default.nix#L187
> 
> These two uses of `pkgs.` instead of `callPackage` to obtain the needed arguments. Note that the only two occurrences of `pkgs.` happen to be the two derivations that cause the most trouble here. I smell the source of the problem thereabouts.


I'll think about it
