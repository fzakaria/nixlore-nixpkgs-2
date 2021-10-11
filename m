From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcaudiolib: 1.1 -> 1.2
Date: Mon, 11 Oct 2021 19:42:13 +0000
Message-ID: <134429.rc726526997@nixpkgs.nixlore.dev>
In-Reply-To: <134429.patch.707d6cb8ecba@nixpkgs.nixlore.dev>
References: <134429@nixpkgs.nixlore.dev> <134429.patch.707d6cb8ecba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134429#discussion_r726526997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pcaudiolib/default.nix b/pkgs/development/libraries/pcaudiolib/default.nix
> @@ -5,13 +5,13 @@
> [...]
>      owner = "espeak-ng";
>      repo = "pcaudiolib";
>      rev = version;
> -    sha256 = "0c55hlqqh0m7bcb3nlgv1s4a22s5bgczr1cakjh3767rjb10khi0";
> +    sha256 = "sha256-ZG/HBk5DHaZP/H3M01vDr3M2nP9awwsPuKpwtalz3EE=";
>    };
>  
>    nativeBuildInputs = [ autoconf automake which libtool pkg-config ];

Why not use autoreconfHook to simplify this?
