From: "omgbebebe" <omgbebebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxkb: init at 0.9.0
Date: Sun, 07 Mar 2021 11:40:36 +0000
Message-ID: <115323.rc589016867@nixpkgs.nixlore.dev>
In-Reply-To: <115323.rc589015767@nixpkgs.nixlore.dev>
References: <115323@nixpkgs.nixlore.dev> <115323.rc589015767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115323#discussion_r589016867
X-GitHub-Login: omgbebebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gxkb/default.nix b/pkgs/applications/misc/gxkb/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, gtk3, libwnck3, libxklavier
> +, appindicatorSupport ? false, libayatana-appindicator-gtk3
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "gxkb-${version}";

thanks!
