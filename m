From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.27 -> 0.6.30
Date: Mon, 14 Aug 2023 21:09:16 +0000
Message-ID: <249097.rc1293972841@nixpkgs.nixlore.dev>
In-Reply-To: <249097.rc1293883469@nixpkgs.nixlore.dev>
References: <249097@nixpkgs.nixlore.dev> <249097.rc1293883469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249097#discussion_r1293972841
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -1,33 +1,35 @@
> [...]
> -  appimageTools,
> -  lib,
> -  fetchurl,
> -}: let
> +{ appimageTools
> +, lib
> +, fetchurl
> +,

done automatically by nixpkgs-fmt as far as I'm aware, but guess I can edit the file with nano or smth post fmt
