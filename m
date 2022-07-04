From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.10.1 -> 0.11.0
Date: Mon, 04 Jul 2022 07:22:06 +0000
Message-ID: <179637.rc912698777@nixpkgs.nixlore.dev>
In-Reply-To: <179637.rc911991717@nixpkgs.nixlore.dev>
References: <179637@nixpkgs.nixlore.dev> <179637.rc911991717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179637#discussion_r912698777
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>    buildInputs = lib.optional withReadline readline;
> -  configureFlags = lib.optional withReadline "--with-readline";
> +  configureFlags = lib.optionals withReadline [ "--with-readline" ];

Commented my feelings there, thanks for the link :)
