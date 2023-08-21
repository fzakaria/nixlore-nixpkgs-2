From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkscape: 1.2.2 -> 1.3, lib2geom: 1.2.2 -> 1.3
Date: Mon, 21 Aug 2023 15:19:01 +0000
Message-ID: <245431.rc1300272024@nixpkgs.nixlore.dev>
In-Reply-To: <245431.patch.c5b219ec902d@nixpkgs.nixlore.dev>
References: <245431@nixpkgs.nixlore.dev> <245431.patch.c5b219ec902d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245431#discussion_r1300272024
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -58,11 +59,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "inkscape";
> -  version = "1.2.2";
> +  version = "1.3";
>  
>    src = fetchurl {
>      url = "https://media.inkscape.org/dl/resources/file/inkscape-${version}.tar.xz";

The release notes at https://gitlab.com/inkscape/inkscape/-/releases/INKSCAPE_1_3 suggest to switch to this scheme instead:

```suggestion
    url = "https://inkscape.org/release/inkscape-${version}/source/archive/xz/dl/inkscape-${version}.tar.xz";
```
