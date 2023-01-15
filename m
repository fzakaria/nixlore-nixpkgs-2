From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc961: init at 9.6.1
Date: Sun, 15 Jan 2023 20:54:14 +0000
Message-ID: <210973.rc1070687952@nixpkgs.nixlore.dev>
In-Reply-To: <210973.patch.e3b8b316a7f1@nixpkgs.nixlore.dev>
References: <210973@nixpkgs.nixlore.dev> <210973.patch.e3b8b316a7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210973#discussion_r1070687952
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.1.nix b/pkgs/development/compilers/ghc/9.6.1.nix
> @@ -0,0 +1,5 @@
> +import ./common-hadrian.nix rec {
> +  version = "9.6.0.20230111";
> +  url = "https://downloads.haskell.org/~ghc/9.6.1-alpha1/ghc-${version}-src.tar.xz";
> +  sha256 = "c9647f22d8858d43c4a654ae1ef4b94660337f5658417d6344dca0d3946c6945";
> +}

This is quite beautiful.
