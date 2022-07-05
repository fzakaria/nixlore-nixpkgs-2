From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.netchannel:_2.0.0_=E2=86=92_2.1.1?= =?utf-8?q?;_ocamlPackages.mirage-xen:_6.0.0_=E2=86=92_7.2.0?=
Date: Tue, 05 Jul 2022 13:16:48 +0000
Message-ID: <180201.rc913786011@nixpkgs.nixlore.dev>
In-Reply-To: <180201.patch.6fcbb3cab8b7@nixpkgs.nixlore.dev>
References: <180201@nixpkgs.nixlore.dev> <180201.patch.6fcbb3cab8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180201#discussion_r913786011
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-xen/default.nix b/pkgs/development/ocaml-modules/mirage-xen/default.nix
> @@ -19,28 +19,14 @@
> [...]
> -      --replace "@OCAMLFIND_DESTDIR@" "$OCAMLFIND_DESTDIR"
> -  '';
> -
> -  minimumOCamlVersion = "4.08";
> +  minimalOCamlVersion = "4.08";
>  
>    nativeBuildInputs = [
>      pkg-config

pkg-config should be unnecessary now.
