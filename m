From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Thu, 24 Mar 2022 20:03:31 +0000
Message-ID: <162745.rc834679639@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc830879336@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc830879336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r834679639
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/type_conv/108.08.00.nix b/pkgs/development/ocaml-modules/type_conv/108.08.00.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ ocaml findlib ];
> -  buildInputs = [ camlp4 ];
> +  propagatedBuildInputs = [ camlp4 ];

Reverted all changes to `type_conv`
