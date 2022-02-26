From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cardano-wallet
Date: Sat, 26 Feb 2022 09:38:31 +0000
Message-ID: <161723.c1051911045@nixpkgs.nixlore.dev>
In-Reply-To: <161723@nixpkgs.nixlore.dev>
References: <161723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161723#issuecomment-1051911045
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is a stupid change as there is already a flake.nix file in the upstream and most of the benefits gained from a nixpkgs are mitigated by the fact that it would need hundreds of packages just for it alone.
Motivation was this PR #148354 wanted to add daedalus (a frontend to cardano-wallet). I completly underestimated the work needed to get even cardano-wallet building in nixpkgs and i see that maintaining would be a hassle too.
