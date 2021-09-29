From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ocamlPackages: update a bunch of libraries from the mirage universe
Date: Wed, 29 Sep 2021 09:28:24 +0000
Message-ID: <132550.rc718326248@nixpkgs.nixlore.dev>
In-Reply-To: <132550.patch.4847d1b6c284@nixpkgs.nixlore.dev>
References: <132550@nixpkgs.nixlore.dev> <132550.patch.4847d1b6c284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132550#discussion_r718326248
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/ppx.nix b/pkgs/development/ocaml-modules/cstruct/ppx.nix
> @@ -13,20 +12,8 @@ buildDunePackage {
>  
>    minimumOCamlVersion = "4.07";

```suggestion
  minimalOCamlVersion = "4.08";
```

Build of `ocaml-ng.ocamlPackages_4_07.ppx_cstruct` fails with:

>   File "ppx/ppx_cstruct.ml", line 347, characters 27-36:
  Error: This expression has type 'a option
         but an expression was expected of type string
