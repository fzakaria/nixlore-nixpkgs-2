From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Thu, 11 Jun 2020 15:43:31 +0000
Message-ID: <90143.rc438884897@nixpkgs.nixlore.dev>
In-Reply-To: <90143.patch.b381d9b4cc5b@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev> <90143.patch.b381d9b4cc5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#discussion_r438884897
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -2537,6 +2537,7 @@ default-package-overrides:
> 
>  extra-packages:
>    - aeson < 0.8                         # newer versions don't work with GHC 7.6.x or earlier
> +  - Agda == 2.6.1                       # Fix agda version

Please, add an explanation into the code why it is a static version, so people after you would know the cause of the configuration.
