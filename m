From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Thu, 24 Nov 2022 03:48:50 +0000
Message-ID: <202022.rc1031032112@nixpkgs.nixlore.dev>
In-Reply-To: <202022.patch.21c4d08cd65a@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev> <202022.patch.21c4d08cd65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#discussion_r1031032112
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -1,40 +1,40 @@
>  # pkgs/development/haskell-modules/configuration-hackage2nix.yaml
>  
> -compiler: ghc-9.0.2
> +compiler: ghc-9.2.4

Ah, good catch here.  I should have known something like this would be necessary.
