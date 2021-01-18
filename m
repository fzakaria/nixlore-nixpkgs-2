From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udig: init at 2.0.0
Date: Mon, 18 Jan 2021 21:55:32 +0000
Message-ID: <101520.rc559809890@nixpkgs.nixlore.dev>
In-Reply-To: <101520.rc530036206@nixpkgs.nixlore.dev>
References: <101520@nixpkgs.nixlore.dev> <101520.rc530036206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101520#discussion_r559809890
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/udig/default.nix b/pkgs/applications/gis/udig/default.nix
> @@ -0,0 +1,70 @@
> +{ stdenv, fetchurl, unzip, makeWrapper, jre8, libXtst, gdal }:
> +let
> +  inherit (stdenv.hostPlatform) system;

Well, I've reworked this part a bit, based on https://github.com/NixOS/nixpkgs/pull/93615#issuecomment-754752145
