From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lisp-packages.nix: update Nyxt
Date: Wed, 28 Jul 2021 12:44:54 +0000
Message-ID: <131665.rc678265171@nixpkgs.nixlore.dev>
In-Reply-To: <131665.rc677414128@nixpkgs.nixlore.dev>
References: <131665@nixpkgs.nixlore.dev> <131665.rc677414128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131665#discussion_r678265171
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
> @@ -194,7 +194,7 @@ let lispPackages = rec {
>        owner = "atlas-engineer";
>        repo = "nyxt";
>        rev = "${version}";
> -      sha256 = "sha256-eSRNfzkAzGTorLjdHo1LQEKLx4ASdv3RGXIFZ5WFIXk=";
> +      sha256 = "sha256:0kzm05swhyb197cjfd3iglf60b997sx7v95yxzyq483jxqbcxm0r";

Wait, what is «allowed» here? They won't work without it if you mean `hash = `, and they won't be in SRI format without prefix in `sha256 =` case
