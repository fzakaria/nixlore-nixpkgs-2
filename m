From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 28 Nov 2022 22:39:46 +0000
Message-ID: <202015.rc1034122584@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.c0d8c84f4024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034122584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22060,11 +22060,13 @@ with pkgs;
> [...]
>        inherit newScope;
> -      inherit lib stdenv fetchurl fetchpatch fetchgit fetchFromGitHub makeSetupHook makeWrapper writeText;
> +      inherit lib fetchurl fetchpatch fetchgit fetchFromGitHub makeSetupHook makeWrapper writeText;
>        inherit bison cups dconf harfbuzz libGL perl gtk3 ninja;
>        inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi;
> +      inherit darwin;
>        inherit buildPackages;
>        inherit libglvnd;

```suggestion
      inherit darwin buildPackages libglvnd;
```
