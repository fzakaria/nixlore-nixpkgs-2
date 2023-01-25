From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just: 1.11.0 -> 1.13.0
Date: Wed, 25 Jan 2023 14:29:10 +0000
Message-ID: <212606.rc1086711201@nixpkgs.nixlore.dev>
In-Reply-To: <212606.rc1086707679@nixpkgs.nixlore.dev>
References: <212606@nixpkgs.nixlore.dev> <212606.rc1086707679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212606#discussion_r1086711201
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
> @@ -10,21 +10,21 @@
> [...]
> -  cargoHash = "sha256-pgktCRxYlxo/kMdBm3/dzdU3rOXSNFY9IIE8j8Dgro0=";
> +  cargoHash = "sha256-91C/5m2avsW7GKQDg/Ez9fzzFhe8ih1De1RbV/MBJbM=";
>  
>    nativeBuildInputs = [ installShellFiles ];
>    buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
>  
> -  nativeCheckInputs = [ coreutils bash ];
> +  checkInputs = [ coreutils bash ];

The checks certainly require coreutils & IIRC require bash. But this should remain native
