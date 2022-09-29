From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.wayland: 1.0 -> 1.1; update wayland-proxy-virtwl
Date: Thu, 29 Sep 2022 12:35:53 +0000
Message-ID: <193514.rc983487263@nixpkgs.nixlore.dev>
In-Reply-To: <193514.patch.a1cc9f3fe377@nixpkgs.nixlore.dev>
References: <193514@nixpkgs.nixlore.dev> <193514.patch.a1cc9f3fe377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193514#discussion_r983487263
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wayland-proxy-virtwl/default.nix b/pkgs/tools/wayland/wayland-proxy-virtwl/default.nix
> @@ -20,20 +23,22 @@ ocamlPackages.buildDunePackage rec {
>    '';
>  
>    useDune2 = true;
> -  minimumOCamlVersion = "4.08";
> +  minimumOCamlVersion = "4.12";

```suggestion
  minimalOCamlVersion = "4.12";
```

(suggestion applies to the other package too)

Also please drop the `useDune2` attributes.
