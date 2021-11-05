From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcaml: rename `name` to `pname`
Date: Fri, 05 Nov 2021 13:09:50 +0000
Message-ID: <143994.rc743646993@nixpkgs.nixlore.dev>
In-Reply-To: <143994.patch.e601787f7ef1@nixpkgs.nixlore.dev>
References: <143994@nixpkgs.nixlore.dev> <143994.patch.e601787f7ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143994#discussion_r743646993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix b/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix
> @@ -1,14 +1,14 @@
> [...]
>    hash ? "",
>    minimumSupportedOcamlVersion ? "4.02", ...
>  }@args:
>  
>  buildOcaml (args // {
> -  inherit name version minimumSupportedOcamlVersion;
> +  inherit pname version minimumSupportedOcamlVersion;
>    src = fetchurl {

This should use fetchFromGitHub, right?
