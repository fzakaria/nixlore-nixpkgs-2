From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tdlib: Fix system dependencies
Date: Tue, 02 Jun 2020 10:26:09 +0000
Message-ID: <89350.c637445587@nixpkgs.nixlore.dev>
In-Reply-To: <89350@nixpkgs.nixlore.dev>
References: <89350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89350#issuecomment-637445587
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poscat0x04 Could you fix this in cabal2nix?

You'll have to send a PR adding `tdjson` to this list here:

https://github.com/NixOS/cabal2nix/blob/39f6c39f2a54fe97be07ea61cd127358283f903c/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs#L16-L26

That way, we won't need to specifically add a fix for this here in nixpkgs.
