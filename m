From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Mon, 15 Mar 2021 23:47:16 +0000
Message-ID: <116302.rc594765432@nixpkgs.nixlore.dev>
In-Reply-To: <116302.patch.ee19647ec3a3@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.patch.ee19647ec3a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r594765432
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/extlib/default.nix b/pkgs/development/ocaml-modules/extlib/default.nix
> @@ -2,12 +2,13 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "ocaml${ocaml.version}-extlib";
> +  version = "1.7.8";
>  
> -  src = fetchurl {
> -    url = "http://ygrek.org.ua/p/release/ocaml-extlib/extlib-1.7.7.tar.gz";
> -    sha256 = "1sxmzc1mx3kg62j8kbk0dxkx8mkf1rn70h542cjzrziflznap0s1";
> + src = fetchurl {

Indent is messed up on this line:
```suggestion
  src = fetchurl {
```
