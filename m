From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.ocamlbuild:_0.14.1_=E2=86=92_0.14?= =?utf-8?q?.2?=
Date: Mon, 10 Oct 2022 00:10:13 +0000
Message-ID: <194703.rc990861987@nixpkgs.nixlore.dev>
In-Reply-To: <194703.patch.001e9f4391b4@nixpkgs.nixlore.dev>
References: <194703@nixpkgs.nixlore.dev> <194703.patch.001e9f4391b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194703#discussion_r990861987
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -691,9 +691,6 @@ let
>  
>      lablgtk3-sourceview3 = callPackage ../development/ocaml-modules/lablgtk3/sourceview3.nix { };
>  
> -    lablgtk_2_14 = callPackage ../development/ocaml-modules/lablgtk/2.14.0.nix {
> -      inherit (pkgs.gnome2) libgnomecanvas gtksourceview;
> -    };

Seems to be unpublished on opam so fine for removal.
