From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloop: fix hashes for the v1.4.13
Date: Fri, 01 Apr 2022 22:27:26 +0000
Message-ID: <166874.rc840953624@nixpkgs.nixlore.dev>
In-Reply-To: <166874.patch.f9b9a473c612@nixpkgs.nixlore.dev>
References: <166874@nixpkgs.nixlore.dev> <166874.patch.f9b9a473c612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166874#discussion_r840953624
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
>  
>      outputHashMode = "recursive";
>      outputHashAlgo = "sha256";
> -    outputHash = if stdenv.isLinux && stdenv.isx86_64 then "sha256-jqcecAM51qEDmTim2VBNm8IO8wQmwU19R57Zk4pxwSA="
> +    outputHash = if stdenv.isLinux && stdenv.isx86_64 then "sha256-AiF/ih15Jd0WuDP/0vU0vdaSo3FGjWXos+hNVBayFz4="
>      else if stdenv.isDarwin && stdenv.isx86_64 then "sha256-WJytRIbsygi4zoIVfkJmzWyFe2p8mQuT4DDO5KDKopY="

```suggestion
    else if stdenv.isDarwin && stdenv.isx86_64 then "sha256-LD23YpcNhWfioGDMqb1plqLy87ZHzT0zvIyc4O4WP5g="
```
