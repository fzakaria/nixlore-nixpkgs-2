From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: init diet, irmin-chunk, mirage-block-combinators, mirage-block-ramdisk, mirage-block-unix, wodan
Date: Mon, 28 Dec 2020 16:43:50 +0000
Message-ID: <107667.rc549411688@nixpkgs.nixlore.dev>
In-Reply-To: <107667.rc549404869@nixpkgs.nixlore.dev>
References: <107667@nixpkgs.nixlore.dev> <107667.rc549404869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107667#discussion_r549411688
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wodan/irmin.nix b/pkgs/development/ocaml-modules/wodan/irmin.nix
> @@ -0,0 +1,19 @@
> [...]
> +, mirage-block-ramdisk, mirage-block-unix, wodan }:
> +
> +buildDunePackage rec {
> +  pname = "wodan-irmin";
> +  inherit (wodan) version src useDune2;
> +
> +  propagatedBuildInputs = [
> +    irmin-chunk

Builds anyway?
