From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml-hidapi: init at 1.1.1
Date: Sun, 23 Aug 2020 06:48:33 +0000
Message-ID: <96049.rc475180077@nixpkgs.nixlore.dev>
In-Reply-To: <96049.patch.3fa7f23d9c64@nixpkgs.nixlore.dev>
References: <96049@nixpkgs.nixlore.dev> <96049.patch.3fa7f23d9c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96049#discussion_r475180077
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -618,6 +618,8 @@ let
>  
>      ocamlgraph = callPackage ../development/ocaml-modules/ocamlgraph { };
>  
> +    ocaml-hidapi = callPackage ../development/ocaml-modules/ocaml-hidapi { };

It would be less confusing if the attribute and the directory were the same as the library name (i.e., hidapi, without any “ocaml-” prefix).
