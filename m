From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: update stackage and hackage
Date: Sat, 24 Sep 2022 07:22:19 +0000
Message-ID: <192273.c1256892212@nixpkgs.nixlore.dev>
In-Reply-To: <192273@nixpkgs.nixlore.dev>
References: <192273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192273#issuecomment-1256892212
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `x86_64-darwin` (and likely also `aarch64-darwin`) regression see

* https://gitlab.haskell.org/ghc/ghc/-/issues/20592
* https://gitlab.haskell.org/ghc/ghc/-/merge_requests/7111

Not sure yet what this means for *us*.

Edit: Seems like the header doesn't exist in our `libffi` derivation. Gathering from context, this is an extra header apple ships?
