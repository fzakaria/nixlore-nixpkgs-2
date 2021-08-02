From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pkgs/development: deprecate phases
Date: Mon, 02 Aug 2021 22:20:28 +0000
Message-ID: <132449.rc681305497@nixpkgs.nixlore.dev>
In-Reply-To: <132449.rc681297822@nixpkgs.nixlore.dev>
References: <132449@nixpkgs.nixlore.dev> <132449.rc681297822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132449#discussion_r681305497
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -131,7 +131,6 @@ let
>        nativeBuildInputs = [ buildPackages.cabal2nix-unwrapped ];
>        preferLocalBuild = true;
>        allowSubstitutes = false;
> -      phases = ["installPhase"];

fixed + I also removed  `preferLocalBuild` and `allowSubstitutes`
