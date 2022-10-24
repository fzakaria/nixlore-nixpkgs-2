From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 24 Oct 2022 01:04:59 +0000
Message-ID: <184394.rc1002809788@nixpkgs.nixlore.dev>
In-Reply-To: <184394.patch.d4c96363c4d1@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.patch.d4c96363c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r1002809788
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/data-encoding/default.nix b/pkgs/development/ocaml-modules/data-encoding/default.nix
> @@ -3,31 +3,35 @@
> [...]
> +, either
>  , alcotest
>  , crowbar
>  }:
>  
>  buildDunePackage {
>    pname = "data-encoding";
> -  version = "0.4.0";

Can you put in another PR ?
