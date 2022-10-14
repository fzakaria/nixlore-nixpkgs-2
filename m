From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.re: 1.9.0 -> 1.10.4
Date: Fri, 14 Oct 2022 11:16:12 +0000
Message-ID: <195928.rc995647616@nixpkgs.nixlore.dev>
In-Reply-To: <195928.rc995456632@nixpkgs.nixlore.dev>
References: <195928@nixpkgs.nixlore.dev> <195928.rc995456632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195928#discussion_r995647616
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/re/default.nix b/pkgs/development/ocaml-modules/re/default.nix
> @@ -2,15 +2,13 @@
> [...]
>  buildDunePackage rec {
>    pname = "re";
> -  version = "1.9.0";
> +  version = "1.10.4";
>  
> -  minimumOCamlVersion = "4.02";
> -
> -  useDune2 = lib.versionAtLeast ocaml.version "4.08";

The problem is not about building the library (this dune 2 can do) but using it with dune 1.
