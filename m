From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Sat, 25 Dec 2021 21:32:24 +0000
Message-ID: <152113.rc775171801@nixpkgs.nixlore.dev>
In-Reply-To: <152113.patch.36e9995603c6@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev> <152113.patch.36e9995603c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#discussion_r775171801
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +, glib
> +, libarchive
> +}:
> +let
> +  davinci = (
> +    stdenv.mkDerivation rec {
> +      pname = "davinci-resolve";
> +      version = "17.4.1";

Updated to 17.4.2, see https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=davinci-resolve
