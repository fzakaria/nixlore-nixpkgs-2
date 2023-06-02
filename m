From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpexs: 15.0.0 -> 18.4.1
Date: Fri, 02 Jun 2023 17:00:12 +0000
Message-ID: <233482.rc1214611883@nixpkgs.nixlore.dev>
In-Reply-To: <233482.patch.916f9bcaee1e@nixpkgs.nixlore.dev>
References: <233482@nixpkgs.nixlore.dev> <233482.patch.916f9bcaee1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233482#discussion_r1214611883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jpexs/default.nix b/pkgs/development/tools/jpexs/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "jpexs";
> -  version = "15.0.0";
> +  version = "18.4.1";
>  
>    src = fetchzip {
>      url = "${meta.homepage}/releases/download/version${version}/ffdec_${version}.zip";

```suggestion
    url = "https://github.com/jindrapetrik/jpexs-decompiler/releases/download/version${version}/ffdec_${version}.zip";
```
because we might change the homepage in the future
