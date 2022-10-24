From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 24 Oct 2022 01:02:49 +0000
Message-ID: <184394.rc1002809322@nixpkgs.nixlore.dev>
In-Reply-To: <184394.patch.41c72571389b@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.patch.41c72571389b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r1002809322
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/carton/default.nix b/pkgs/development/ocaml-modules/carton/default.nix
> @@ -2,19 +2,19 @@
> [...]
> -, crowbar, alcotest-lwt, lwt, findlib, mirage-flow, cmdliner, hxd
> +, crowbar, alcotest-lwt, lwt, findlib, mirage-flow, cmdliner_1_1, hxd
>  }:
>  
>  buildDunePackage rec {
>    pname = "carton";
> -  version = "0.4.3";
> +  version = "0.4.4";

Can you rebase ? this change is already done in master
