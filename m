From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Mon, 15 Feb 2021 18:44:07 +0000
Message-ID: <110184.rc576372507@nixpkgs.nixlore.dev>
In-Reply-To: <110184.patch.e27fbc8536b0@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev> <110184.patch.e27fbc8536b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#discussion_r576372507
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/irmin/pack.nix b/pkgs/development/ocaml-modules/irmin/pack.nix
> @@ -9,9 +11,9 @@ buildDunePackage rec {
>  
>    useDune2 = true;
>  
> -  propagatedBuildInputs = [ index irmin ocaml_lwt ];
> +  propagatedBuildInputs = [ index irmin irmin-layers ocaml_lwt fpath ];

`fpath` need not be propagated.
