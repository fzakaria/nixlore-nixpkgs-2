From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shellFor: add a doBenchmark argument for enabling benchmark deps
Date: Wed, 04 Nov 2020 01:08:47 +0000
Message-ID: <102683.c721456169@nixpkgs.nixlore.dev>
In-Reply-To: <102683@nixpkgs.nixlore.dev>
References: <102683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102683#issuecomment-721456169
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build tests.haskell-shellFor

------------------------------------------

I've confirmed locally that the hash for `tests.haskell-shellFor` doesn't change with the introduction of this PR.  That's a good indication that this PR at least won't affect any current users negatively.

I've also tested it against the example in https://github.com/NixOS/nixpkgs/pull/102323#issuecomment-720859113, and it appears to correctly give benchmark deps.
