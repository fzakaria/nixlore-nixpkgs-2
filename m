From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cstruct: 6.0.1 -> 6.1.0
Date: Thu, 07 Jul 2022 14:30:21 +0000
Message-ID: <180436.rc915944409@nixpkgs.nixlore.dev>
In-Reply-To: <180436@nixpkgs.nixlore.dev>
References: <180436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180436#discussion_r915944409
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/git/paf.nix b/pkgs/development/ocaml-modules/git/paf.nix
> @@ -25,7 +25,7 @@
>  buildDunePackage {
>    pname = "git-paf";
>  
> -  inherit (git) version src minimumOCamlVersion useDune2;
> +  inherit (git) version src minimumOCamlVersion;

```suggestion
  inherit (git) version src minimalOCamlVersion;
```
