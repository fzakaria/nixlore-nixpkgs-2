From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Tue, 16 Feb 2021 07:42:46 +0000
Message-ID: <112302.rc576606382@nixpkgs.nixlore.dev>
In-Reply-To: <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.patch.ecab2a2e0e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r576606382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-cairo/default.nix b/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
> @@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./META.patch ];
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ ocaml automake gnum4 autoconf unzip
> +  nativeBuildInputs = [ pkg-config unzip ];
> +  buildInputs = [ ocaml automake gnum4 autoconf

more nativeBuildInputs.
