From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haskell shell completion
Date: Wed, 16 Dec 2020 12:23:34 +0000
Message-ID: <106591.c746210154@nixpkgs.nixlore.dev>
In-Reply-To: <106591@nixpkgs.nixlore.dev>
References: <106591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106591#issuecomment-746210154
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn 

> We are brainstorming right now about redesigning the process (something which we really want to hear your opinion about

To be honest, I don't really have strong opinions either way.

It seems like a lot of people just end up using `callCabal2nix` (or the related `callHackage`), so as long as those work nicely with cabal2nix, I'm happy.

> The biggest advantage is that the haskell packages can be fixed, without having to re-release cabal2nix.

I agree that this does sound nice, but maybe another solution would be to add more people as maintainers for `cabal2nix` and push out releases faster.
