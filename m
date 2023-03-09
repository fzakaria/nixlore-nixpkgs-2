From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rivercarro: 0.1.4 -> 0.2.1
Date: Thu, 09 Mar 2023 15:29:15 +0000
Message-ID: <215719.rc1131202939@nixpkgs.nixlore.dev>
In-Reply-To: <215719.patch.1929e29f01f5@nixpkgs.nixlore.dev>
References: <215719@nixpkgs.nixlore.dev> <215719.patch.1929e29f01f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215719#discussion_r1131202939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
> @@ -43,7 +48,7 @@ stdenv.mkDerivation rec {
>      description = "A layout generator for river Wayland compositor, fork of rivertile";
>      license = licenses.gpl3Plus;
>      platforms = platforms.linux;
> +    broken = stdenv.isAarch64;

This should have a little comment why the package was marked broken
