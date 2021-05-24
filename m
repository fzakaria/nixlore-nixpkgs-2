From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Mon, 24 May 2021 15:01:48 +0000
Message-ID: <123986.rc638031772@nixpkgs.nixlore.dev>
In-Reply-To: <123986.patch.22b245893735@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.patch.22b245893735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r638031772
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/parany/default.nix b/pkgs/development/ocaml-modules/parany/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildDunePackage rec {
>    pname = "parany";
> -  version = "8.0.0";
> +  version = "12.0.3";

Please set `minimumOCamlVersion = "4.03"`.
