From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell-language-server, stylish-haskell: Fix build on GHC 8.10.*
Date: Fri, 11 Sep 2020 12:48:27 +0000
Message-ID: <97744.c691074572@nixpkgs.nixlore.dev>
In-Reply-To: <97744@nixpkgs.nixlore.dev>
References: <97744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744#issuecomment-691074572
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build haskellPackages.haskell-language-server
@GrahamcOfBorg build haskellPackages.stylish-haskell
@GrahamcOfBorg build haskell.packages.ghc8102.haskell-language-server
@GrahamcOfBorg build haskell.packages.ghc8102.hls-brittany
