From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_deriving: 4.5 -> 5.1 and related changes
Date: Sun, 03 Jan 2021 21:14:30 +0000
Message-ID: <108137.rc551055155@nixpkgs.nixlore.dev>
In-Reply-To: <108137.rc551054738@nixpkgs.nixlore.dev>
References: <108137@nixpkgs.nixlore.dev> <108137.rc551054738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108137#discussion_r551055155
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -918,7 +918,7 @@ let
>  
>      ppx_blob =
>        if lib.versionAtLeast ocaml.version "4.02"
> -      then callPackage ../development/ocaml-modules/ppx_blob {}
> +      then callPackage ../development/ocaml-modules/ppx_blob { }

Yeah, it's left over, removed it.
