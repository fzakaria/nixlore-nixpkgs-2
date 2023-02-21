From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grandperspective: init at 3.0.1
Date: Tue, 21 Feb 2023 09:27:31 +0000
Message-ID: <210886.rc1112792772@nixpkgs.nixlore.dev>
In-Reply-To: <210886@nixpkgs.nixlore.dev>
References: <210886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210886#discussion_r1112792772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/grandperspective/default.nix b/pkgs/applications/misc/grandperspective/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, fetchurl, undmg, ... }:
> +
> +let
> +  appName = "GrandPerspective.app";
> +  version = "3.0.1";

Please use lib.stringsReplace inlined
