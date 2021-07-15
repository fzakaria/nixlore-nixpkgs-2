From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdaPackages.standard-library: 1.6 -> 1.7
Date: Thu, 15 Jul 2021 08:30:43 +0000
Message-ID: <127639.c880504884@nixpkgs.nixlore.dev>
In-Reply-To: <127639@nixpkgs.nixlore.dev>
References: <127639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127639#issuecomment-880504884
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turion Thanks!

I was talking to @sternenseemann about this on Matrix, but how would you feel about adding `nixosTests.agda` and `agdaPackages.standard-library` to our `haskell-updates` jobset?

That way you would get pinged in messages like https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-879521411 whenever those derivations break on the `haskell-updates` branch.  The NixOS/haskell team would then also know to watch out for agda-related stuff in nixpkgs (which I had no idea about before @sternenseemann brought it up).

In order to do this, you'd basically just need to add  `nixosTests.agda` and `agdaPackages.standard-library` to https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/top-level/release-haskell.nix and send a PR to the `haskell-updates` branch.
