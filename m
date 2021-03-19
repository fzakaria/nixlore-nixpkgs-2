From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.bitstring:_4.0.1_=E2=86=92_4.1.0?=
Date: Fri, 19 Mar 2021 08:02:47 +0000
Message-ID: <116345.rc597472939@nixpkgs.nixlore.dev>
In-Reply-To: <116345.rc594776297@nixpkgs.nixlore.dev>
References: <116345@nixpkgs.nixlore.dev> <116345.rc594776297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116345#discussion_r597472939
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bitstring/ppx.nix b/pkgs/development/ocaml-modules/bitstring/ppx.nix
> @@ -3,6 +3,10 @@
>  , ounit
>  }:
>  
> +if !lib.versionAtLeast ppxlib.version "0.22.0"

Indeed. Thanks.
