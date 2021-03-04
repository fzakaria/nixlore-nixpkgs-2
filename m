From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Thu, 04 Mar 2021 02:32:25 +0000
Message-ID: <114436.rc586998247@nixpkgs.nixlore.dev>
In-Reply-To: <114436.rc583780910@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev> <114436.rc583780910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#discussion_r586998247
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/beauty-line-icon-theme/default.nix b/pkgs/data/icons/beauty-line-icon-theme/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, gtk3, gnome-icon-theme, hicolor-icon-theme }:
> +
> +stdenv.mkDerivation rec {
> +  pname   = "BeautyLine";
> +  version = "0.0.1";
> +
> +  src = builtins.fetchTarball {

It automatically extracts the content and it should correct permissions. Alternative fetchurl can be used but fetchTarball in an icon theme is very unusual.
