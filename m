From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cstruct: 6.0.1 -> 6.1.0
Date: Thu, 07 Jul 2022 14:29:32 +0000
Message-ID: <180436.rc915943418@nixpkgs.nixlore.dev>
In-Reply-To: <180436@nixpkgs.nixlore.dev>
References: <180436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180436#discussion_r915943418
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
> @@ -1,20 +1,21 @@
> [...]
>  buildDunePackage rec {
>    pname = "dns";
> -  version = "5.0.1";
> +  version = "6.2.2";
>  
>    useDune2 = true;
> -  minimumOCamlVersion = "4.07";
> +  minimumOCamlVersion = "4.08";

```suggestion
  minimalOCamlVersion = "4.08";
```
