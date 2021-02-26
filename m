From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: init at 0.0.1
Date: Fri, 26 Feb 2021 16:58:01 +0000
Message-ID: <114436.rc583780910@nixpkgs.nixlore.dev>
In-Reply-To: <114436.patch.4f7156d54f9c@nixpkgs.nixlore.dev>
References: <114436@nixpkgs.nixlore.dev> <114436.patch.4f7156d54f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114436#discussion_r583780910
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

Please use fetchzip.
