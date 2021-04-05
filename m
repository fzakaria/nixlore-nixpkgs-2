From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skipper: init at 3.2.25.1701
Date: Mon, 05 Apr 2021 23:55:01 +0000
Message-ID: <99233.rc607399523@nixpkgs.nixlore.dev>
In-Reply-To: <99233.patch.fc34784b8dc3@nixpkgs.nixlore.dev>
References: <99233@nixpkgs.nixlore.dev> <99233.patch.fc34784b8dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99233#discussion_r607399523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/inventic/skipper.nix b/pkgs/applications/editors/inventic/skipper.nix
> @@ -0,0 +1,60 @@
> +{ stdenv, lib, fetchzip, autoPatchelfHook, makeWrapper, unzip,
> +boost172, curl, libX11, libpng12, libxml2, libxslt, openssl, postgresql, qt5
> +, zlib }:
> +
> +let
> +  desktopFileTemplate = ./skipper.desktop;

We have a function called makeDesktopItem which should be used instead of this extra file.
