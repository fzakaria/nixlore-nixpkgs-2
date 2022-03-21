From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Mon, 21 Mar 2022 09:04:16 +0000
Message-ID: <162745.rc830879433@nixpkgs.nixlore.dev>
In-Reply-To: <162745.r915420552@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.r915420552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r830879433
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/type_conv/109.60.01.nix b/pkgs/development/ocaml-modules/type_conv/109.60.01.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ ocaml findlib ];
> -  buildInputs = [ camlp4 ];
> +  propagatedBuildInputs = [ camlp4 ];

Same comment.
