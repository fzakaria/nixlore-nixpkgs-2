From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 4.0.0 -> 4.2.0
Date: Sun, 04 Sep 2022 19:49:00 +0000
Message-ID: <187924.rc962361035@nixpkgs.nixlore.dev>
In-Reply-To: <187924.rc962359785@nixpkgs.nixlore.dev>
References: <187924@nixpkgs.nixlore.dev> <187924.rc962359785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187924#discussion_r962361035
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchFromGitHub, cmake,
> +{ stdenv, lib, fetchFromGitHub, cmake, fetchpatch,
>    mesa, libGLU, glfw,
>    libX11, libXi, libXcursor, libXrandr, libXinerama,
>    alsaSupport ? stdenv.hostPlatform.isLinux, alsa-lib,

updated
