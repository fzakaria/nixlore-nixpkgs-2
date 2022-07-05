From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.hxd: 0.3.1 -> 0.3.2
Date: Tue, 05 Jul 2022 13:47:33 +0000
Message-ID: <180237.rc913819625@nixpkgs.nixlore.dev>
In-Reply-To: <180237.patch.f7b56d9cafd6@nixpkgs.nixlore.dev>
References: <180237@nixpkgs.nixlore.dev> <180237.patch.f7b56d9cafd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180237#discussion_r913819625
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hxd/default.nix b/pkgs/development/ocaml-modules/hxd/default.nix
> @@ -5,22 +5,17 @@
> [...]
>  buildDunePackage rec {
>    pname = "hxd";
> -  version = "0.3.1";
> +  version = "0.3.2";
>  
>    useDune2 = true;
>  
>    minimumOCamlVersion = "4.06";

```suggestion
  minimumOCamlVersion = "4.08";
```
https://github.com/ocaml/opam-repository/blob/master/packages/hxd/hxd.0.3.2/opam#L19
