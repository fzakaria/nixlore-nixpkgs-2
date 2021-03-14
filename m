From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Sun, 14 Mar 2021 16:48:10 +0000
Message-ID: <116302.rc593928756@nixpkgs.nixlore.dev>
In-Reply-To: <116302.patch.ee19647ec3a3@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.patch.ee19647ec3a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r593928756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/extlib/default.nix b/pkgs/development/ocaml-modules/extlib/default.nix
> @@ -3,11 +3,11 @@
> [...]
> -  name = "ocaml${ocaml.version}-extlib-1.7.7";
> +  name = "ocaml${ocaml.version}-extlib-1.7.8";
>  
> -  src = fetchurl {
> -    url = "http://ygrek.org.ua/p/release/ocaml-extlib/extlib-1.7.7.tar.gz";
> -    sha256 = "1sxmzc1mx3kg62j8kbk0dxkx8mkf1rn70h542cjzrziflznap0s1";
> + src = fetchurl {
> +    url = "https://ygrek.org/p/release/ocaml-extlib/extlib-1.7.8.tar.gz";

```suggestion
    url = "https://ygrek.org/p/release/ocaml-extlib/extlib-${version}.tar.gz";
```
