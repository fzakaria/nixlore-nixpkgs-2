From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udig: init at 2.0.0
Date: Fri, 27 Nov 2020 20:22:34 +0000
Message-ID: <101520.rc531774296@nixpkgs.nixlore.dev>
In-Reply-To: <101520.rc530036206@nixpkgs.nixlore.dev>
References: <101520@nixpkgs.nixlore.dev> <101520.rc530036206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101520#discussion_r531774296
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/udig/default.nix b/pkgs/applications/gis/udig/default.nix
> @@ -0,0 +1,70 @@
> +{ stdenv, fetchurl, unzip, makeWrapper, jre8, libXtst, gdal }:
> +let
> +  inherit (stdenv.hostPlatform) system;

> Platforms should be sufficient for this.

What do you mean?
