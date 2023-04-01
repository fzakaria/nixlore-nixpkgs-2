From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qxmledit: 0.9.15 -> 0.9.17
Date: Sat, 01 Apr 2023 00:36:07 +0000
Message-ID: <203936.rc1155026585@nixpkgs.nixlore.dev>
In-Reply-To: <203936.patch.3e81474faf6e@nixpkgs.nixlore.dev>
References: <203936@nixpkgs.nixlore.dev> <203936.patch.3e81474faf6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203936#discussion_r1155026585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/qxmledit/default.nix b/pkgs/applications/editors/qxmledit/default.nix
> @@ -23,9 +28,10 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      broken = stdenv.isDarwin;
> -    description = "Simple XML editor based on qt libraries" ;
> +    description = "Simple XML editor based on qt libraries";
>      homepage = "https://sourceforge.net/projects/qxmledit";
>      license = licenses.lgpl2;
>      platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
