From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cloudflare-warp: 2022.02.24 -> 2022.7.421
Date: Sun, 07 Aug 2022 20:36:08 +0000
Message-ID: <185542.rc939719335@nixpkgs.nixlore.dev>
In-Reply-To: <185542.patch.a416f28b8348@nixpkgs.nixlore.dev>
References: <185542@nixpkgs.nixlore.dev> <185542.patch.a416f28b8348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185542#discussion_r939719335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cloudflare-warp/default.nix b/pkgs/tools/networking/cloudflare-warp/default.nix
> @@ -27,7 +28,7 @@ stdenv.mkDerivation rec {
>      runHook preInstall
>  
>      mv usr $out
> -    mv lib $out
> +    cp -a lib $out && rm -rf lib

```suggestion
    cp -a lib $out
    rm -rf lib
```
