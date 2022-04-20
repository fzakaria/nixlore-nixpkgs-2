From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Wed, 20 Apr 2022 02:53:34 +0000
Message-ID: <168113.c1103418083@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1103418083
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sorry, I don't quite understand? This PR changes the predicate _from_ `isPower` _to_ `isPower32BigEndian`. (maybe this was a result of the confusion I caused with my error above).
> 
> `isPower`, not `isPowerPC`. On `master` it's `isPowerPC` atm (aka `isPower32BigEndian`), but it really should be `isPower` since GHC has NCG support for all (?) power pc platforms.

@sternenseemann sorry, I still do not understand what you are asking for.  I must be really stupid.  After this commit, there are no occurrences of the string `isPowerPC` anywhere in nixpkgs:

```
nix@moore:/nix/git/nixpkgs$ git rev-parse HEAD
bc623b3ab7d2f37b177d3eab72f2a6d8109ac61f
nix@moore:/nix/git/nixpkgs$ rg isPowerPC
nix@moore:/nix/git/nixpkgs$
```

If this has not resolved your request, could you please make a self-contained statement of what you are asking me to do?
