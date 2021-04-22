From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.sedlex_2: 2.2 -> 2.3
Date: Thu, 22 Apr 2021 19:13:28 +0000
Message-ID: <119622.rc618672304@nixpkgs.nixlore.dev>
In-Reply-To: <119622.patch.d61b96cadb3c@nixpkgs.nixlore.dev>
References: <119622@nixpkgs.nixlore.dev> <119622.patch.d61b96cadb3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119622#discussion_r618672304
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sedlex/2.nix b/pkgs/development/ocaml-modules/sedlex/2.nix
> @@ -4,12 +4,11 @@
> [...]
> -, ppx_tools_versioned
> -, ocaml-migrate-parsetree
> +, ppxlib
>  , uchar
>  }:
>  
> -if lib.versionOlder ocaml.version "4.02.3"
> +if lib.versionOlder ocaml.version "4.04"

Requiring OCaml version at least 4.08 seems more appropriate.
