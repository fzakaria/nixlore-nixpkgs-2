From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] master_me: init at 1.2.0
Date: Tue, 11 Jul 2023 20:22:07 +0000
Message-ID: <226373.rc1260240712@nixpkgs.nixlore.dev>
In-Reply-To: <226373.patch.060a39096f18@nixpkgs.nixlore.dev>
References: <226373@nixpkgs.nixlore.dev> <226373.patch.060a39096f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226373#discussion_r1260240712
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/master_me/default.nix b/pkgs/applications/audio/master_me/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchFromGitHub, libGL, libX11, libXext, libXrandr, pkg-config
> +, python3, Cocoa }:

formatting nitpick:
```suggestion
{ lib
, stdenv
, fetchFromGitHub
, libGL
, libX11
, libXext
, libXrandr
, pkg-config
, python3
, Cocoa
}:
```
