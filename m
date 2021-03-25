From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.ppxlib:_0.15.0_=E2=86=92_0.22.0?=
Date: Thu, 25 Mar 2021 07:36:41 +0000
Message-ID: <117399.rc601150450@nixpkgs.nixlore.dev>
In-Reply-To: <117399.rc600594729@nixpkgs.nixlore.dev>
References: <117399@nixpkgs.nixlore.dev> <117399.rc600594729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117399#discussion_r601150450
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
> @@ -21,9 +20,6 @@ buildDunePackage rec {
>      ppx_tools_versioned ocaml-migrate-parsetree
>    ];
>  
> -  doCheck = true;

Fixed the tests for all versions by overriding `ppx_deriving` (as for `elpi`).
