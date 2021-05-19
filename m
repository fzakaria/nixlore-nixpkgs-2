From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: install AUTORS again
Date: Wed, 19 May 2021 07:57:53 +0000
Message-ID: <123533.rc635000995@nixpkgs.nixlore.dev>
In-Reply-To: <123533.patch.ea78a9a3ad62@nixpkgs.nixlore.dev>
References: <123533@nixpkgs.nixlore.dev> <123533.patch.ea78a9a3ad62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123533#discussion_r635000995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
> @@ -55,6 +55,10 @@ stdenv.mkDerivation rec {
>      "-Dgnome_shell_gresource=true"
>    ];
>  
> +  postInstall = ''
> +    install -Dm644 -t $out/share/doc/${pname} $src/AUTHORS $src/*.md

Is it possible to copy it from current directory rather than src?
