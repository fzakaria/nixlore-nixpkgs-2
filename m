From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Thu, 11 Jun 2020 16:06:19 +0000
Message-ID: <90143.rc438902571@nixpkgs.nixlore.dev>
In-Reply-To: <90143.rc438901934@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev> <90143.rc438901934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#discussion_r438902571
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2537,6 +2537,7 @@ default-package-overrides:
> 
>  extra-packages:
>    - aeson < 0.8                         # newer versions don't work with GHC 7.6.x or earlier
> +  - Agda == 2.6.1                       # allows agdaPackages to depend on a fixed version

I was trying not to make it too long but I guess this doesn't matter
