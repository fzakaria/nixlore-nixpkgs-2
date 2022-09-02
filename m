From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.monad-bayes: Jailbreak for GHC 9.*
Date: Fri, 02 Sep 2022 13:49:49 +0000
Message-ID: <189234.rc961700742@nixpkgs.nixlore.dev>
In-Reply-To: <189234.rc961551342@nixpkgs.nixlore.dev>
References: <189234@nixpkgs.nixlore.dev> <189234.rc961551342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189234#discussion_r961700742
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -133,4 +133,9 @@ self: super: {
>  
>    # 2022-05-31: weeder 2.3.0 requires GHC 9.2
>    weeder = doDistribute self.weeder_2_3_1;
> +
> +  # 2022-09-01:
> +  # Restrictive upper bound on base.
> +  # Remove once version 1.* is released
> +  monad-bayes = doJailbreak super.monad-bayes;

Sure :) applied change and rebased.
