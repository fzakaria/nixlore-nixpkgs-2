From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] haskellPackages: update stackage and hackage
Date: Thu, 18 Aug 2022 04:22:05 +0000
Message-ID: <185755.c1219024584@nixpkgs.nixlore.dev>
In-Reply-To: <185755@nixpkgs.nixlore.dev>
References: <185755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185755#issuecomment-1219024584
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @kragniz It looks like there is an error on `master` when building `hedgewars`.  It doesn't appear haskell-related: https://hydra.nixos.org/build/187770554/nixlog/4.

I marked it broken in 60f7d277414 and f303875.
