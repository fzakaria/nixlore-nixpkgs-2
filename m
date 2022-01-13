From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] ocamlPackages.ppxlib: 0.23.0 -> 0.24.0
Date: Thu, 13 Jan 2022 16:18:53 +0000
Message-ID: <154901.rc784114661@nixpkgs.nixlore.dev>
In-Reply-To: <154901.patch.06fabc424d93@nixpkgs.nixlore.dev>
References: <154901@nixpkgs.nixlore.dev> <154901.patch.06fabc424d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154901#discussion_r784114661
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppxlib/default.nix b/pkgs/development/ocaml-modules/ppxlib/default.nix
> @@ -2,7 +2,7 @@
>  , version ?
>    if lib.versionAtLeast ocaml.version "4.07"
>    then if lib.versionAtLeast ocaml.version "4.08"
> -  then "0.23.0" else "0.15.0" else "0.13.0"
> +  then "0.24.0" else "0.15.0" else "0.13.0"

@vbgl Where does this logic come from? From what I can see in the ppxlib changelog and in the opam files, recent ppxlib versions are compatible with OCaml >= 4.04.
