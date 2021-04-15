From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-adblock: init at 1.4
Date: Thu, 15 Apr 2021 16:06:44 +0000
Message-ID: <119367.rc614202263@nixpkgs.nixlore.dev>
In-Reply-To: <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev> <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367#discussion_r614202263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/spotify-adblock.nix b/pkgs/applications/audio/spotify/spotify-adblock.nix
> @@ -0,0 +1,217 @@
> +{ fetchFromGitHub, spotify, spotify-unwrapped,
> +  gtk3, libxkbcommon, # spotify-unwrapped-1.1.55.498
> +  # copy paste from spotify/default.nix:
> +  fetchurl, lib, stdenv, squashfsTools, xorg, alsaLib, makeWrapper, openssl, freetype

```suggestion
{ fetchFromGitHub, spotify, spotify-unwrapped
, gtk3, libxkbcommon # spotify-unwrapped-1.1.55.498
  # copy paste from spotify/default.nix:
, fetchurl, lib, stdenv, squashfsTools, xorg, alsaLib, makeWrapper, openssl, freetype
```
