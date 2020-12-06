From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.stdint: 0.6.0 -> 0.7.0
Date: Sun, 06 Dec 2020 15:53:12 +0000
Message-ID: <106072.rc537066079@nixpkgs.nixlore.dev>
In-Reply-To: <106072.patch.cc70e2ef6cad@nixpkgs.nixlore.dev>
References: <106072@nixpkgs.nixlore.dev> <106072.patch.cc70e2ef6cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106072#discussion_r537066079
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/stdint/default.nix b/pkgs/development/ocaml-modules/stdint/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildDunePackage rec {
>    pname = "stdint";
> -  version = "0.6.0";
> +  version = "0.7.0";
>  
>    minimumOCamlVersion = "4.07";

Introduces support with lower OCaml versions.

```suggestion
  minimumOCamlVersion = "4.03";
```
