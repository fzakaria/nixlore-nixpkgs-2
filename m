From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] openjdk*: disable JavaFX by default; openjfx*: add with{Media,Webkit} options and remove gtk2
Date: Sat, 04 Feb 2023 11:58:23 +0000
Message-ID: <206643.rc1096527430@nixpkgs.nixlore.dev>
In-Reply-To: <206643.patch.45d339096f07@nixpkgs.nixlore.dev>
References: <206643@nixpkgs.nixlore.dev> <206643.patch.45d339096f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206643#discussion_r1096527430
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/11.nix b/pkgs/development/compilers/openjdk/openjfx/11.nix
> @@ -1,6 +1,8 @@
>  { stdenv, lib, fetchFromGitHub, writeText, gradle_7, pkg-config, perl, cmake
>  , gperf, gtk2, gtk3, libXtst, libXxf86vm, glib, alsa-lib, ffmpeg_4-headless, python3, ruby, icu68
> -, openjdk11-bootstrap }:
> +, openjdk11-bootstrap
> +, withMedia ? true
> +, withWebKit ? false }:

```suggestion
, withWebKit ? false 
}:
```
