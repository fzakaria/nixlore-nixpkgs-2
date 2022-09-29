From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.wayland: 1.0 -> 1.1; update wayland-proxy-virtwl
Date: Thu, 29 Sep 2022 12:40:57 +0000
Message-ID: <193514.rc983492450@nixpkgs.nixlore.dev>
In-Reply-To: <193514.patch.a1cc9f3fe377@nixpkgs.nixlore.dev>
References: <193514@nixpkgs.nixlore.dev> <193514.patch.a1cc9f3fe377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193514#discussion_r983492450
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wayland-proxy-virtwl/default.nix b/pkgs/tools/wayland/wayland-proxy-virtwl/default.nix
> @@ -1,39 +1,43 @@
> [...]
> -  useDune2 = true;
> -  minimumOCamlVersion = "4.08";
> +  minimalOCamlVersion = "4.12";
>  
>    strictDeps = true;
>    nativeBuildInputs = [
> -    ocamlPackages.ppx_cstruct
> +    buildPackages.ocamlPackages.ppx_cstruct

Does this not get spliced? D:
