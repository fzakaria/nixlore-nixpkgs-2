From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.awa:_0.1.0_=E2=86=92_0.1.1?=
Date: Mon, 23 Jan 2023 06:02:06 +0000
Message-ID: <212050.rc1083672277@nixpkgs.nixlore.dev>
In-Reply-To: <212050.rc1083601575@nixpkgs.nixlore.dev>
References: <212050@nixpkgs.nixlore.dev> <212050.rc1083601575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212050#discussion_r1083672277
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hkdf/default.nix b/pkgs/development/ocaml-modules/hkdf/default.nix
> @@ -4,15 +4,14 @@ buildDunePackage rec {
>    pname = "hkdf";
>    version = "1.0.4";
>  
> -  minimumOCamlVersion = "4.07";
> +  minimalOCamlVersion = "4.08";

It’s not related to the version of Dune.
