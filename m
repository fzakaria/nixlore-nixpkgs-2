From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Thu, 15 Jul 2021 15:15:33 +0000
Message-ID: <116690.rc670558562@nixpkgs.nixlore.dev>
In-Reply-To: <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.patch.8487cdff99ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r670558562
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -97,8 +97,8 @@ let
>                else v))
>        ) (lib.attrNames set)
>      );
> -  mkCoq = version: callPackage ../applications/science/logic/coq {
> -    inherit version ocamlPackages_4_05 ocamlPackages_4_09 ocamlPackages_4_10;
> +  mkCoq = origin: callPackage ../applications/science/logic/coq {
> +    inherit origin ocamlPackages_4_05 ocamlPackages_4_09 ocamlPackages_4_10;

This is a case where `version` would be just as fine, wouldn't it?
