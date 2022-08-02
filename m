From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools: Fix cross-compilation
Date: Tue, 02 Aug 2022 16:07:51 +0000
Message-ID: <182705.rc935778159@nixpkgs.nixlore.dev>
In-Reply-To: <182705.rc935617044@nixpkgs.nixlore.dev>
References: <182705@nixpkgs.nixlore.dev> <182705.rc935617044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182705#discussion_r935778159
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/samtools/default.nix b/pkgs/applications/science/biology/samtools/default.nix
> @@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> -  nativeBuildInputs = [ perl ];
> +  # tests require `bgzip` from the htslib package

Done
