From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Wed, 09 Sep 2020 07:01:34 +0000
Message-ID: <97465.rc485382755@nixpkgs.nixlore.dev>
In-Reply-To: <97465.rc485210602@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev> <97465.rc485210602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#discussion_r485382755
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ asciidoc asciidoctor makeWrapper ];
>  
> -  buildInputs = with perlPackages; [ perl DateCalc ];
> +  buildInputs = with perlPackages; [ perl DateCalc bash ];

Went for option number 3
