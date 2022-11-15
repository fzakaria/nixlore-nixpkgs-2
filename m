From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scryer-prolog: 0.9.0 -> 0.9.1
Date: Tue, 15 Nov 2022 21:02:57 +0000
Message-ID: <201054.rc1023255669@nixpkgs.nixlore.dev>
In-Reply-To: <201054.rc1023247634@nixpkgs.nixlore.dev>
References: <201054@nixpkgs.nixlore.dev> <201054.rc1023247634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201054#discussion_r1023255669
X-GitHub-Login: wkral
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

There is still an indirect dependency on openssl through the native-tls lib.
