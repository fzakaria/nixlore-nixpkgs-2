From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: 1.1.11 -> 1.1.16
Date: Wed, 04 Aug 2021 14:58:26 +0000
Message-ID: <132254.rc682698577@nixpkgs.nixlore.dev>
In-Reply-To: <132254.patch.ce2d6c8e978a@nixpkgs.nixlore.dev>
References: <132254@nixpkgs.nixlore.dev> <132254.patch.ce2d6c8e978a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132254#discussion_r682698577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/default.nix b/pkgs/development/libraries/zchunk/default.nix
> @@ -33,6 +31,13 @@ stdenv.mkDerivation rec {
> [...]
>    ] ++ lib.optional stdenv.isDarwin argp-standalone;
>  
> +
> +  outputs = [
> +    "out"
> +    "lib"
> +    "dev"
> +  ];

Please use one line for these.
