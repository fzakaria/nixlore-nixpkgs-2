From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc94x: apply the Cabal cycle patch on aarch64-darwin
Date: Wed, 09 Aug 2023 10:17:42 +0000
Message-ID: <247723.c1671054686@nixpkgs.nixlore.dev>
In-Reply-To: <247723@nixpkgs.nixlore.dev>
References: <247723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247723#issuecomment-1671054686
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SamirTalwar Notably, this breaks

* [GHC 9.4.2](https://hydra.nixos.org/build/230943178/nixlog/1) on aarch64-darwin
* [GHC 9.4.3](https://hydra.nixos.org/build/230935095/nixlog/1) on aarch64-darwin

It could be interesting to investigate why this is, alternatively we can drop the patch there, we'd probably not miss it.
