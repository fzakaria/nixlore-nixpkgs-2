From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.elpi: 1.11.2 -> 1.11.4
Date: Fri, 28 Aug 2020 06:36:06 +0000
Message-ID: <96463.rc478860491@nixpkgs.nixlore.dev>
In-Reply-To: <96463.rc478471198@nixpkgs.nixlore.dev>
References: <96463@nixpkgs.nixlore.dev> <96463.rc478471198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96463#discussion_r478860491
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -1,21 +1,21 @@
> [...]
>  
>    minimumOCamlVersion = "4.04";
>  
> -  buildInputs = [ ppx_tools_versioned ];
> +  buildInputs = [ perl ppxlib ];
>  
> -  propagatedBuildInputs = [ camlp5 ppx_deriving re ];
> +  propagatedBuildInputs = [ ncurses camlp5 ppx_deriving re ];

You’re welcome. Thanks for your contributions.
