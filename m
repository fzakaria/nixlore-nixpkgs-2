From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cardano-wallet
Date: Sat, 26 Feb 2022 02:34:55 +0000
Message-ID: <161723.c1051484350@nixpkgs.nixlore.dev>
In-Reply-To: <161723@nixpkgs.nixlore.dev>
References: <161723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161723#issuecomment-1051484350
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package cardano-wallet without IFD and haskell.nix.

Ok, so that's what it *is* but the motivation doesn't tell *why* we would want to get rid of both properties. I can understand that we want to get rid of IFDs because nixpkgs doesn't permit this? Is this the fundamental motivation here?

This then begs the question how is this intended to be maintained? Who is going to ensure that this will be updated properly for each release?

If it's really just the IFD side of things, what IFDs are left after Haskell.nix's materialization feature? Could the remaining IFDs (if any) be cached as well? At least that would make maintaining this at least somewhat reasonable.

If this is somehow because not wanting Haskell.nix, fair, but the motivation needs to explain why. If I'm going to start guessing even more here that's not helpful.
