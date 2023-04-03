From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Mon, 03 Apr 2023 11:21:54 +0000
Message-ID: <215561.rc1155828581@nixpkgs.nixlore.dev>
In-Reply-To: <215561.rc1155817702@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev> <215561.rc1155817702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#discussion_r1155828581
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
> @@ -199,6 +199,9 @@ let
>              --prefix LIBRARY_PATH "$libPath"
>          done
>        '';
> +
> +      # see: https://github.com/NixOS/nixpkgs/commit/7c73d1e0258453b7ee08305e284197f8a7f7940c
> +      NIX_CFLAGS_COMPILE = [ "--sysroot=/" ];

Thanks, I'll try without.
