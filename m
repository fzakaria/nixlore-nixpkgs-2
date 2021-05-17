From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] godot: 3.2.2 -> 3.3.2
Date: Mon, 17 May 2021 00:01:18 +0000
Message-ID: <123126.rc633158431@nixpkgs.nixlore.dev>
In-Reply-To: <123126.patch.d788ab3a1440@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev> <123126.patch.d788ab3a1440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126#discussion_r633158431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,27 +1,28 @@
> -{ stdenv, lib, fetchFromGitHub, scons, pkg-config, libX11, libXcursor
> -, libXinerama, libXrandr, libXrender, libpulseaudio ? null
> +{ stdenv, lib, fetchFromGitHub, scons, pkg-config, libudev ? null, libX11
> +, libXcursor , libXinerama, libXrandr, libXrender, libpulseaudio ? null
>  , libXi ? null, libXext, libXfixes, freetype, openssl
>  , alsaLib, libGLU, zlib, yasm ? null }:

```suggestion
{ stdenv, lib, fetchFromGitHub, scons, pkg-config, libudev, libX11
, libXcursor , libXinerama, libXrandr, libXrender, libpulseaudio
, libXi, libXext, libXfixes, freetype, openssl
, alsaLib, libGLU, zlib, yasm }:
```

If those packages are null you are doing something wrong here.
