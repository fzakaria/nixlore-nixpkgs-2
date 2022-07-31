From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Sun, 31 Jul 2022 18:58:11 +0000
Message-ID: <181242.c1200480143@nixpkgs.nixlore.dev>
In-Reply-To: <181242@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#issuecomment-1200480143
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskell.packages.ghc8107` is also not built by Hydra by default.

I kind of wanna question why such a trivial utility needs to have such a non trivial dependency tree and can't be built with GHC 9.* despite being released like yesterday?
