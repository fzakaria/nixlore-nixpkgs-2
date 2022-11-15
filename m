From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scryer-prolog: 0.9.0 -> 0.9.1
Date: Tue, 15 Nov 2022 20:52:25 +0000
Message-ID: <201054.rc1023247634@nixpkgs.nixlore.dev>
In-Reply-To: <201054.patch.1a0449aba32c@nixpkgs.nixlore.dev>
References: <201054@nixpkgs.nixlore.dev> <201054.patch.1a0449aba32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201054#discussion_r1023247634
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

openssl must be remove here.
