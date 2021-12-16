From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Improvements to qgis and grass packaging, introduce qgis-ltr derivation
Date: Thu, 16 Dec 2021 14:06:29 +0000
Message-ID: <150286.rc770568053@nixpkgs.nixlore.dev>
In-Reply-To: <150286.patch.5c7230dae32b@nixpkgs.nixlore.dev>
References: <150286@nixpkgs.nixlore.dev> <150286.patch.5c7230dae32b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150286#discussion_r770568053
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -37,6 +38,7 @@ stdenv.mkDerivation rec {
>      "--with-readline"
>      "--with-wxwidgets"
>      "--with-netcdf"
> +    "--with-pdal"

On `darwin`, `pdal` should also similarly be disabled here pending a resolution to https://github.com/asmaloney/libE57Format/issues/48
