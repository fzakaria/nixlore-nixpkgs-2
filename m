From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Tue, 27 Sep 2022 19:01:50 +0000
Message-ID: <188389.rc981612347@nixpkgs.nixlore.dev>
In-Reply-To: <188389.rc981610686@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.rc981610686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r981612347
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/decompress/default.nix b/pkgs/development/ocaml-modules/decompress/default.nix
> @@ -1,23 +1,23 @@
> [...]
> -, checkseum, bigarray-compat, optint, cmdliner
> +, checkseum, optint, cmdliner
>  , bigstringaf, alcotest, camlzip, base64, ctypes, fmt
>  }:
>  
>  buildDunePackage rec {
> -  version = "1.4.2";
> +  version = "1.4.3";

For [`decompress`](https://github.com/ocaml/opam-repository/blob/master/packages/decompress/decompress.1.5.1/opam#L19) (v1.5.1) is:

Missing from `buildInputs`:
* cmdliner

Missing from `checkInputs`:
* crowbar
* rresult
