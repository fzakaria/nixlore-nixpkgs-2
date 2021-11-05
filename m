From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] haskellPackages: update stackage and hackage
Date: Fri, 05 Nov 2021 09:49:19 +0000
Message-ID: <142641.c961757712@nixpkgs.nixlore.dev>
In-Reply-To: <142641@nixpkgs.nixlore.dev>
References: <142641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-961757712
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rvl I've marked `hyper-haskell` as broken because it depends on an insecure version of electron in [316dee0](https://github.com/NixOS/nixpkgs/commit/316dee019773144e26dcf333cfe67638bca28577). Sorry for not giving you the normal full 7 days to respond to [#142641 (comment)](https://github.com/NixOS/nixpkgs/pull/142641#issuecomment-957358476).

Don't quite agree with that: Marking it as broken changes the error message in an inaccurate way: The package builds fine, but uses an insecure dependency and that should be communicated to the user. To get rid of the eval error, adding it to `dont-distribute-packages` should suffice.
