From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-packages: add functional-linear-algebra library at v0.1
Date: Wed, 14 Oct 2020 12:32:37 +0000
Message-ID: <100466.rc504637953@nixpkgs.nixlore.dev>
In-Reply-To: <100466.patch.c78dc9cf5be4@nixpkgs.nixlore.dev>
References: <100466@nixpkgs.nixlore.dev> <100466.patch.c78dc9cf5be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100466#discussion_r504637953
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
> @@ -26,5 +26,8 @@ let
>      cubical = callPackage ../development/libraries/agda/cubical { };
>  
>      generic = callPackage ../development/libraries/agda/generic { };
> +
> +    fla = callPackage

Why not call it `functional-linear-algebra`?
