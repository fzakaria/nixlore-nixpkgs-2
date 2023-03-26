From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Sun, 26 Mar 2023 18:40:34 +0000
Message-ID: <222524.rc1148615863@nixpkgs.nixlore.dev>
In-Reply-To: <222524@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1148615863
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -3,7 +3,7 @@
>  { pname, version, nativeBuildInputs ? [], enableParallelBuilding ? true, ... }@args:
>  
>  let Dune =
> -  let dune-version = args . duneVersion or (if args.useDune2 or true then "2" else "1"); in
> +  let dune-version = args . duneVersion or (if args.useDune2 or true then "3" else "1"); in

Hmm this doesn't seem right, why did you change it?
