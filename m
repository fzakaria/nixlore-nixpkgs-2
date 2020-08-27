From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.3.6 -> 3.3.8
Date: Thu, 27 Aug 2020 02:02:01 +0000
Message-ID: <96328.rc477915946@nixpkgs.nixlore.dev>
In-Reply-To: <96328.rc477153630@nixpkgs.nixlore.dev>
References: <96328@nixpkgs.nixlore.dev> <96328.rc477153630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96328#discussion_r477915946
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/merlin/default.nix b/pkgs/development/tools/ocaml/merlin/default.nix
> @@ -2,13 +2,15 @@
> [...]
>  buildDunePackage rec {
>    pname = "merlin";
> -  version = "3.3.6";
> +  version = "3.3.7";
>  
>    minimumOCamlVersion = "4.02.1";
>  
> +  useDune2 = true;

Reported to upstream https://github.com/ocaml/merlin/issues/1157
