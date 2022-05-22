From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 1.1.2 -> 1.2
Date: Sun, 22 May 2022 21:31:12 +0000
Message-ID: <173184.rc878928392@nixpkgs.nixlore.dev>
In-Reply-To: <173184.patch.c1e680f8da4a@nixpkgs.nixlore.dev>
References: <173184@nixpkgs.nixlore.dev> <173184.patch.c1e680f8da4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173184#discussion_r878928392
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -53,11 +53,11 @@ let
> [...]
>    pname = "inkscape";
> -  version = "1.1.2";
> +  version = "1.2";
>  
>    src = fetchurl {
> -    url = "https://media.inkscape.org/dl/resources/file/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-P/5UoG0LJaTNi260JFNu8e0gW+E0Q6Oc1DfIx7ibltE=";
> +    url = "https://media.inkscape.org/dl/resources/file/${pname}-${version}_2022-05-15_dc2aedaf03.tar.xz";

```suggestion
    url = "https://media.inkscape.org/dl/resources/file/inkscape-${version}.tar.xz";
```
