From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 08:53:58 +0000
Message-ID: <176998.c1150853534@nixpkgs.nixlore.dev>
In-Reply-To: <176998@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#issuecomment-1150853534
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m a bit sceptical. haskell.packages.ghc8107.purescript was fixed by me last week and all it took me was about an hour, so I’m not sure all this manually orchestrated stuff is necessary.

I’m away for the weekend, I’ll have a closer look next week.

> On 9. Jun 2022, at 10:45, Dennis Gosnell ***@***.***> wrote:
> 
> ﻿
> Stepping back a bit, is there a way to run cabal2nix on every package in a cabal.project.freeze file, using the versions therein?
> 
> As far as I know, there is currently no tooling to generate a Nixpkgs Haskell package set based on either a cabal.project.freeze file, or a stack.yaml file.
> 
> There have been some tools in the past that do this, like https://github.com/input-output-hk/stack2nix. There have been other more recent projects that have tried to implement this (but didn't succeed?), like https://github.com/NorfairKing/stacklock2nix.
> 
> (haskell.nix does have this functionality, but it doesn't produce package sets that are compatible with the Nixpkgs Haskell stuff.)
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you were mentioned.
