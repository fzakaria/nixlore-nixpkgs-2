From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.5.1 -> 1.6.1
Date: Wed, 01 Feb 2023 00:37:42 +0000
Message-ID: <212306.rc1092630617@nixpkgs.nixlore.dev>
In-Reply-To: <212306.patch.c8bb1b66fd21@nixpkgs.nixlore.dev>
References: <212306@nixpkgs.nixlore.dev> <212306.patch.c8bb1b66fd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212306#discussion_r1092630617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -84,58 +85,57 @@
> [...]
> +      "${src}/contrib/ffmpeg/A24-fix-eac3-dowmix.patch"
> +      "${src}/contrib/ffmpeg/A25-enable-truehd-pass.patch"
> +      "${src}/contrib/ffmpeg/A26-Update-the-min-version-to-1.4.23.0-for-AMF-SDK.patch"
> +      "${src}/contrib/ffmpeg/A27-avcodec-amfenc-Fixes-the-color-information-in-the-ou.patch"
> +      "${src}/contrib/ffmpeg/A28-avcodec-amfenc-HDR-metadata.patch"
> +      "${src}/contrib/ffmpeg/A30-svt-av1-backports.patch"
>      ];
> +    #configureFlags = lib.remove "--enable-sdl2" old.configureFlags;

```suggestion
```
