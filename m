From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: init at 0.5.0
Date: Tue, 26 Oct 2021 21:37:32 +0000
Message-ID: <142670.rc736941245@nixpkgs.nixlore.dev>
In-Reply-To: <142670.patch.65253522a929@nixpkgs.nixlore.dev>
References: <142670@nixpkgs.nixlore.dev> <142670.patch.65253522a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142670#discussion_r736941245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pocket-casts/default.nix b/pkgs/applications/audio/pocket-casts/default.nix
> @@ -0,0 +1,58 @@
> +{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, makeWrapper, electron_12,
> +alsa-lib, gtk3, libXScrnSaver, libXtst, mesa, nss }:
> +
> +let
> +  # Using Electron 12 to solve errors regarding threading
> +  electron = electron_12;

This should be in top-level.
