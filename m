From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tofi: init at 0.5.0
Date: Sun, 04 Sep 2022 15:24:03 +0000
Message-ID: <189468.rc962331563@nixpkgs.nixlore.dev>
In-Reply-To: <189468.patch.55759fb8805d@nixpkgs.nixlore.dev>
References: <189468@nixpkgs.nixlore.dev> <189468.patch.55759fb8805d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189468#discussion_r962331563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tofi/default.nix b/pkgs/applications/misc/tofi/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, ninja, meson, scdoc
> +, wayland-protocols, freetype, harfbuzz, cairo, pango, wayland, libxkbcommon }:
> +stdenv.mkDerivation rec {

```suggestion
, wayland-protocols, freetype, harfbuzz, cairo, pango, wayland, libxkbcommon
}:

stdenv.mkDerivation rec {
```
