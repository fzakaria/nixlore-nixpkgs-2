From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Move most ocamlPackages to cmdLiner_1_1
Date: Mon, 24 Oct 2022 01:02:29 +0000
Message-ID: <184394.rc1002809260@nixpkgs.nixlore.dev>
In-Reply-To: <184394.patch.90f74748c6da@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev> <184394.patch.90f74748c6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394#discussion_r1002809260
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
> @@ -8,13 +8,13 @@
> [...]
> +, cmdliner_1_1
>  , alcotest
>  }:
>  
>  buildDunePackage rec {
>    pname = "ca-certs-nss";
> -  version = "3.77";
> +  version = "3.80";

Can you move it in it's own PR + change sha256 of source
