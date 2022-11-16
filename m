From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scryer-prolog: 0.9.0 -> 0.9.1
Date: Wed, 16 Nov 2022 12:20:23 +0000
Message-ID: <201054.rc1023923497@nixpkgs.nixlore.dev>
In-Reply-To: <201054.rc1023247634@nixpkgs.nixlore.dev>
References: <201054@nixpkgs.nixlore.dev> <201054.rc1023247634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201054#discussion_r1023923497
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scryer-prolog/default.nix b/pkgs/development/compilers/scryer-prolog/default.nix
> @@ -13,30 +13,21 @@
> [...]
> -    })
>    ];
>  
> -  cargoSha256 = "nqAHVXAmTW9mdE2L2yhpOTz16JbYgQUmCgiFq9pBzUU=";
> +  cargoSha256 = "A6HtvxGTjJliDMUSGkQKB13FRyfBU4EPvrlZ97ic0Ic=";
>  
>    nativeBuildInputs = [ pkg-config rustfmt];
>    buildInputs = [ openssl gmp libmpc mpfr ];

You are right, sorry. I saw [this](https://github.com/mthom/scryer-prolog/commit/9c1de8e00bcf8cf110066fc2a5aff93625fdf9d1) commit and thought that the openssl dependency was completely removed.
