From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 24 Oct 2022 01:07:07 +0000
Message-ID: <184394.rc1002810165@nixpkgs.nixlore.dev>
In-Reply-To: <184394.patch.b5d5c4b16d41@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.patch.b5d5c4b16d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r1002810165
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/default.nix b/pkgs/development/ocaml-modules/git/default.nix
> @@ -2,20 +2,20 @@
> [...]
> +, result, bigstringaf, optint, mirage-flow, domain-name, emile, bigarray-compat
>  , mimic, carton, carton-lwt, carton-git, ipaddr, psq, crowbar, alcotest-lwt
>  }:
>  
>  buildDunePackage rec {
>    pname = "git";
> -  version = "3.5.0";
> +  version = "3.9.0";

Can you put in another PR ?
