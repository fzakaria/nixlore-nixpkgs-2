From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.data-encoding:_0.5.3_=E2=86=92_0.?= =?utf-8?q?6?=
Date: Thu, 16 Mar 2023 17:56:15 +0000
Message-ID: <221443.rc1139159626@nixpkgs.nixlore.dev>
In-Reply-To: <221443.rc1139140601@nixpkgs.nixlore.dev>
References: <221443@nixpkgs.nixlore.dev> <221443.rc1139140601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221443#discussion_r1139159626
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/data-encoding/default.nix b/pkgs/development/ocaml-modules/data-encoding/default.nix
> @@ -14,15 +14,18 @@
>  , ppx_expect
>  }:
>  
> -buildDunePackage {
> +buildDunePackage rec {
>    pname = "data-encoding";
> -  version = "0.5.3";
> +  version = "0.6";

The `ligo` package is not yet compatible with anything more recent than 0.6.
