From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.buildPackages.haskell.compiler.ghc96 fail to build
Date: Tue, 04 Jun 2024 10:33:51 +0000
Message-ID: <208959.c2147194169@nixpkgs.nixlore.dev>
In-Reply-To: <208959@nixpkgs.nixlore.dev>
References: <208959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208959#issuecomment-2147194169
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann are you sure it's not `> 9.6` instead of `>= 9.6` because I still saw the old error described here: https://cs-syd.eu/posts/2024-04-20-static-linking-haskell-nix

I just got it working with 9.6.5 in https://github.com/NixOS/nixpkgs/issues/316850#issuecomment-2146987857

Can we backport this fix?
