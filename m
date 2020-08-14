From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-update: Mark essence-of-live-coding* as unbroken
Date: Fri, 14 Aug 2020 07:49:05 +0000
Message-ID: <95338.rc470465814@nixpkgs.nixlore.dev>
In-Reply-To: <95338.rc470382294@nixpkgs.nixlore.dev>
References: <95338@nixpkgs.nixlore.dev> <95338.rc470382294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95338#discussion_r470465814
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -734,10 +734,6 @@ default-package-overrides:
>    - errors-ext ==0.4.2
>    - ersatz ==0.4.8
>    - esqueleto ==3.3.3.2
> -  - essence-of-live-coding ==0.1.0.3
> -  - essence-of-live-coding-gloss ==0.1.0.3
> -  - essence-of-live-coding-pulse ==0.1.0.3
> -  - essence-of-live-coding-quickcheck ==0.1.0.3

Oh, I misunderstood that then. Thanks for pointing out! I always have trouble finding my way around in this very long file.

I guess one could refactor it and put the list of broken packages in a separate file, so one always finds them.
