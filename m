From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haskell shell completion
Date: Sat, 12 Dec 2020 16:07:33 +0000
Message-ID: <106591.c743777525@nixpkgs.nixlore.dev>
In-Reply-To: <106591@nixpkgs.nixlore.dev>
References: <106591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106591#issuecomment-743777525
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one longterm goal might be to migrate all those overrides into nixpkgs and having tooling that can generate derivations will taking overrides defined in nixpkgs into account.

That's probably the best option. We have been using that approached in the ruby packages and it has been working quite well.

The biggest advantage is that the haskell packages can be fixed, without having to re-release cabal2nix.
