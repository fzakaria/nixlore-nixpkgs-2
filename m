From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal-plan-bounds: Unbreak, add myself as maintainer
Date: Mon, 10 Jul 2023 10:57:53 +0000
Message-ID: <242609.c1628713497@nixpkgs.nixlore.dev>
In-Reply-To: <242609@nixpkgs.nixlore.dev>
References: <242609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242609#issuecomment-1628713497
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#240387 updates the default GHC to 9.4 which uses 3.8 by default. Can you rebase your PR on `haskell-updates` and try unbreaking it there (seems like there is a new bounds problem).
