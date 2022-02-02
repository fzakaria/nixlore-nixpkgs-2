From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add jack support
Date: Wed, 02 Feb 2022 10:15:27 +0000
Message-ID: <157782.rc797453676@nixpkgs.nixlore.dev>
In-Reply-To: <157782.patch.e6d8dad2a8b8@nixpkgs.nixlore.dev>
References: <157782@nixpkgs.nixlore.dev> <157782.patch.e6d8dad2a8b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157782#discussion_r797453676
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -35,7 +36,8 @@
>  let
>    audio = lib.optionalString alsaSupport "alsa,"
>      + lib.optionalString pulseSupport "pa,"
> -    + lib.optionalString sdlSupport "sdl,";
> +    + lib.optionalString sdlSupport "sdl,"
> +    + lib.optionalString pulseSupport "jack,";

```suggestion
    + lib.optionalString jackSupport "jack,";
```
