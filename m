From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbench-electron: init at 3.7.5
Date: Wed, 10 Feb 2021 22:31:33 +0000
Message-ID: <112679.rc574124904@nixpkgs.nixlore.dev>
In-Reply-To: <112679.patch.c48b1b395655@nixpkgs.nixlore.dev>
References: <112679@nixpkgs.nixlore.dev> <112679.patch.c48b1b395655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112679#discussion_r574124904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/blockbench-electron/default.nix b/pkgs/applications/graphics/blockbench-electron/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenv, fetchurl, appimageTools, makeWrapper, electron_8 }:
> +
> +let
> +  electron = electron_8;
> +in

This makes the version not easily overwritable. Either use electron_8 directly or inherited it in top-level.
