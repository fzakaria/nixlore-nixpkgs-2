From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Thu, 11 Jun 2020 16:05:18 +0000
Message-ID: <90143.rc438901934@nixpkgs.nixlore.dev>
In-Reply-To: <90143.patch.b381d9b4cc5b@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev> <90143.patch.b381d9b4cc5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#discussion_r438901934
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2537,6 +2537,7 @@ default-package-overrides:
> 
>  extra-packages:
>    - aeson < 0.8                         # newer versions don't work with GHC 7.6.x or earlier
> +  - Agda == 2.6.1                       # allows agdaPackages to depend on a fixed version

Cause still is not understandable, it is not reached in the explanation.

Contributors still do not know the cause. Maybe there was some particular quirk issue and because of it `agda` was fixed.

As you said in the Report text: _"so that the current package set can be fixed to this version and won't break when another version comes out."_, pretty good explanation.
