From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Wed, 22 Mar 2023 13:04:58 +0000
Message-ID: <222524.rc1144780729@nixpkgs.nixlore.dev>
In-Reply-To: <222524.rc1144724475@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev> <222524.rc1144724475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1144780729
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ounit2/default.nix b/pkgs/development/ocaml-modules/ounit2/default.nix
> @@ -4,13 +4,13 @@ buildDunePackage rec {
>    minimalOCamlVersion = "4.04";
>  
>    pname = "ounit2";
> -  version = "2.2.6";
> +  version = "2.2.7";
>  
> -  duneVersion = if lib.versionAtLeast ocaml.version "4.08" then "2" else "1";
> +  duneVersion = "3";

Separate discussion, but we should move to deprecate OCaml older than 4.08 imo.
