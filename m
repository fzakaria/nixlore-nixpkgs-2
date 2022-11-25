From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Fri, 25 Nov 2022 19:08:08 +0000
Message-ID: <202022.rc1032654264@nixpkgs.nixlore.dev>
In-Reply-To: <202022.rc1031032112@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev> <202022.rc1031032112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#discussion_r1032654264
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -1,40 +1,40 @@
>  # pkgs/development/haskell-modules/configuration-hackage2nix.yaml
>  
> -compiler: ghc-9.0.2
> +compiler: ghc-9.2.4

I think we can automate it away (https://github.com/NixOS/nixpkgs/issues/202621). Easy to forget.
