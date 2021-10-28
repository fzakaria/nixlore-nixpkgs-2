From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomotroid: init at 0.13.0
Date: Thu, 28 Oct 2021 16:17:49 +0000
Message-ID: <143401.rc738552984@nixpkgs.nixlore.dev>
In-Reply-To: <143401.patch.5c8015b4d524@nixpkgs.nixlore.dev>
References: <143401@nixpkgs.nixlore.dev> <143401.patch.5c8015b4d524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143401#discussion_r738552984
X-GitHub-Login: figsoda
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

please use a stable url
