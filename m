From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pbkdf: 1.1.0 -> 1.2.0
Date: Fri, 08 Jul 2022 15:13:59 +0000
Message-ID: <180725.rc916913712@nixpkgs.nixlore.dev>
In-Reply-To: <180725.patch.f8f1501120ee@nixpkgs.nixlore.dev>
References: <180725@nixpkgs.nixlore.dev> <180725.patch.f8f1501120ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180725#discussion_r916913712
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pbkdf/default.nix b/pkgs/development/ocaml-modules/pbkdf/default.nix
> @@ -12,12 +12,13 @@ buildDunePackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "abeaumont";
> -    repo = "ocaml-pbkdf";
> +    repo = "ocaml-${pname}";
>      rev = version;
>      sha256 = "sha256-dGi4Vw+7VBpK/NpJ6zdpogm+E6G/oJovXCksJBSmqjI=";
>    };

```suggestion
    minimalOCamlVersion = "4.07";
```
https://github.com/ocaml/opam-repository/blob/master/packages/pbkdf/pbkdf.1.2.0/opam#L15
