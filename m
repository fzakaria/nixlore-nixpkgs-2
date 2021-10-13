From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Wed, 13 Oct 2021 06:17:35 +0000
Message-ID: <141451.rc727731959@nixpkgs.nixlore.dev>
In-Reply-To: <141451.rc727719432@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.rc727719432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r727731959
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -11,7 +11,7 @@
>  
>        lib = import ./lib;
>  
> -      systems = lib.systems.supported.hydra;
> +      systems = lib.platforms.all;

Hmm, well I guess I don't understand why this would ever be limited in the first place. So platforms.all seems sensible
