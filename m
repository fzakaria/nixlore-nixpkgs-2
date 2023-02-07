From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.5.1 -> 1.6.1
Date: Tue, 07 Feb 2023 20:03:24 +0000
Message-ID: <212306.rc1099149238@nixpkgs.nixlore.dev>
In-Reply-To: <212306.patch.c774708a0545@nixpkgs.nixlore.dev>
References: <212306@nixpkgs.nixlore.dev> <212306.patch.c774708a0545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212306#discussion_r1099149238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/svt-av1/default.nix b/pkgs/tools/video/svt-av1/default.nix
> @@ -43,6 +43,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = with licenses; [ aom bsd3 ];
>      maintainers = with maintainers; [ Madouura ];
>      platforms = platforms.unix;

```suggestion
    platforms = platforms.unix;
    # error: use of undeclared identifier 'kCVPixelFormatType_444YpCbCr16BiPlanarVideoRange'
    broken = stdenv.isAarch64 && stdenv.isDarwin;
```
