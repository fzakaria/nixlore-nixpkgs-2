From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml csvtool: init at 2.4
Date: Fri, 21 May 2021 16:25:41 +0000
Message-ID: <122855.rc637051885@nixpkgs.nixlore.dev>
In-Reply-To: <122855.patch.5bf438ebacfd@nixpkgs.nixlore.dev>
References: <122855@nixpkgs.nixlore.dev> <122855.patch.5bf438ebacfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122855#discussion_r637051885
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -230,6 +230,8 @@ let
>  
>      csv-lwt = callPackage ../development/ocaml-modules/csv/lwt.nix { };
>  
> +    csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };

If the behavior of the tool does not depend on the version of OCaml used for compiling it, it may be better to move this attribute up into `pkgs/top-level/all-packages.nix`.
