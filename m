From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlformat: Move into 'ocamlPackages'
Date: Wed, 05 Jul 2023 15:35:49 +0000
Message-ID: <241708.rc1253293844@nixpkgs.nixlore.dev>
In-Reply-To: <241708.patch.cc0557bb27da@nixpkgs.nixlore.dev>
References: <241708@nixpkgs.nixlore.dev> <241708.patch.cc0557bb27da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241708#discussion_r1253293844
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix b/pkgs/development/ocaml-modules/ocamlformat/ocamlformat.nix
> @@ -2,11 +2,7 @@
>  
>  with ocaml-ng.ocamlPackages;

this shouldn't open `ocaml-ng.ocamlPackages`. It's still using the default OCaml version. 

Instead, the library dependencies should be passed as arguments.
