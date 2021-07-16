From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdaPackages.standard-library: 1.6 -> 1.7
Date: Fri, 16 Jul 2021 15:12:43 +0000
Message-ID: <127639.c881522253@nixpkgs.nixlore.dev>
In-Reply-To: <127639@nixpkgs.nixlore.dev>
References: <127639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127639#issuecomment-881522253
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @turion Thanks!
> 
> I was talking to @sternenseemann about this on Matrix, but how would you feel about adding `nixosTests.agda` and `agdaPackages.standard-library` to our `haskell-updates` jobset?
> 
> That way you would get pinged in messages like [#129606 (comment)](https://github.com/NixOS/nixpkgs/pull/129606#issuecomment-879521411) whenever those derivations break on the `haskell-updates` branch. The NixOS/haskell team would then also know to watch out for agda-related stuff in nixpkgs (which I had no idea about before @sternenseemann brought it up).
> 
> In order to do this, you'd basically just need to add `nixosTests.agda` and `agdaPackages.standard-library` to https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/top-level/release-haskell.nix and send a PR to the `haskell-updates` branch.

That's a great idea!

In a language with a more stable release cycle, this wouldn't be necessary because a minor compiler version update should not cause breakage in the whole ecosystem. But unfortunately Agda does this, so we should be alert.
