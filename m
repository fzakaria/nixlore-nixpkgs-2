From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixcw: fix qt wrapping
Date: Fri, 30 Jul 2021 13:04:58 +0000
Message-ID: <131816.rc679909171@nixpkgs.nixlore.dev>
In-Reply-To: <131816.patch.921ca9ab16c8@nixpkgs.nixlore.dev>
References: <131816@nixpkgs.nixlore.dev> <131816.patch.921ca9ab16c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131816#discussion_r679909171
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/unixcw/default.nix b/pkgs/applications/radio/unixcw/default.nix
> @@ -1,5 +1,5 @@
> -{lib, stdenv, fetchurl, libpulseaudio, alsa-lib , pkg-config, qt5}:
> -stdenv.mkDerivation rec {
> +{lib, mkDerivation, fetchurl, libpulseaudio, alsa-lib , pkg-config, qt5}:

```suggestion
{ lib, mkDerivation, fetchurl, libpulseaudio, alsa-lib , pkg-config, qtbase }:

```
