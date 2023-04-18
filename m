From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: migrate to pcre2 on 1.8
Date: Tue, 18 Apr 2023 22:35:32 +0000
Message-ID: <226932.rc1170630037@nixpkgs.nixlore.dev>
In-Reply-To: <226932.rc1170626101@nixpkgs.nixlore.dev>
References: <226932@nixpkgs.nixlore.dev> <226932.rc1170626101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226932#discussion_r1170630037
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -267,19 +265,21 @@ rec {
> [...]
> +    extraBuildInputs = [ pcre ];
>    };
>  
>    crystal_1_8 = generic {
>      version = "1.8.0";
>      sha256 = "sha256-oTvBKrfDkrpJg4gaOVrrKWfsqZC+Z9Lp/jt4ye+Iw/M=";
>      binary = binaryCrystal_1_2;
> +    extraBuildInputs = [ pcre2 ];

Done.
