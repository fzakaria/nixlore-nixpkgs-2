From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: re-init at 0.8.2
Date: Thu, 10 Feb 2022 23:49:16 +0000
Message-ID: <159057.rc804247552@nixpkgs.nixlore.dev>
In-Reply-To: <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
References: <159057@nixpkgs.nixlore.dev> <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159057#discussion_r804247552
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -1,31 +1,113 @@
> [...]
>  let
> -  pname = "qflipper";
> -  version = "0.5.3";
> -  name = "${pname}-${version}";
> -  src = fetchurl {
> -    url = "https://update.flipperzero.one/builds/qFlipper/${version}/qFlipper-x86_64-${version}.AppImage";
> -    sha256 = "sha256-UFGFl1zb0t1y7FBd5EX1YS3npWM5slL/wLiTOF/CLNM=";
> +  version = "0.8.2";

```suggestion
```
