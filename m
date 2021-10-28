From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomotroid: init at 0.13.0
Date: Thu, 28 Oct 2021 16:20:14 +0000
Message-ID: <143401.rc738554931@nixpkgs.nixlore.dev>
In-Reply-To: <143401.rc738552984@nixpkgs.nixlore.dev>
References: <143401@nixpkgs.nixlore.dev> <143401.rc738552984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143401#discussion_r738554931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomotroid/default.nix b/pkgs/applications/misc/pomotroid/default.nix
> @@ -0,0 +1,58 @@
> +{ stdenv, lib, fetchurl, makeWrapper, makeDesktopItem, copyDesktopItems, electron }:
> +
> +let
> +  appIcon = fetchurl {
> +    url = "https://raw.githubusercontent.com/Splode/pomotroid/master/static/icon.png";

You can just use the latest commit and bump it if necessary at some point.
