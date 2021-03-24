From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.ppxlib:_0.15.0_=E2=86=92_0.22.0?=
Date: Wed, 24 Mar 2021 15:30:47 +0000
Message-ID: <117399.rc600594729@nixpkgs.nixlore.dev>
In-Reply-To: <117399.r619874447@nixpkgs.nixlore.dev>
References: <117399@nixpkgs.nixlore.dev> <117399.r619874447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117399#discussion_r600594729
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
> @@ -21,9 +20,6 @@ buildDunePackage rec {
>      ppx_tools_versioned ocaml-migrate-parsetree
>    ];
>  
> -  doCheck = true;

Didn't `ppxlib` 0.22 make `ppx_import`'s tests again? Or am I remembering wrong.
