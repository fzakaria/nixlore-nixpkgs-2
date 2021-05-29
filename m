From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: unstable-2020-07-31 -> unstable-2021-02-08
Date: Sat, 29 May 2021 01:06:17 +0000
Message-ID: <124064.rc641868430@nixpkgs.nixlore.dev>
In-Reply-To: <124064.patch.126469c1c995@nixpkgs.nixlore.dev>
References: <124064@nixpkgs.nixlore.dev> <124064.patch.126469c1c995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124064#discussion_r641868430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/uhhyou.lv2/default.nix b/pkgs/applications/audio/uhhyou.lv2/default.nix
> @@ -32,7 +32,8 @@ stdenv.mkDerivation rec {
>  
>    prePatch = ''
>      patchShebangs generate-ttl.sh
> -    cp patch/NanoVG.cpp lib/DPF/dgl/src/NanoVG.cpp
> +    patchShebangs patch.sh
> +    patchShebangs patch/apply.sh

```suggestion
```
