From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.simpleitk: init at 2.2.1
Date: Fri, 24 Mar 2023 17:42:53 +0000
Message-ID: <222582.rc1147892340@nixpkgs.nixlore.dev>
In-Reply-To: <222582.patch.39fb426da55f@nixpkgs.nixlore.dev>
References: <222582@nixpkgs.nixlore.dev> <222582.patch.39fb426da55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222582#discussion_r1147892340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/generic.nix b/pkgs/development/libraries/itk/generic.nix
> @@ -21,6 +21,13 @@ stdenv.mkDerivation rec {
>      hash = "sha256-deJbza36c0Ohf9oKpO2T4po37pkyI+2wCSeGL4r17Go=";
>    };
>  
> +  itkSimpleITKFiltersSrc = fetchFromGitHub {
> +    owner = "InsightSoftwareConsortium";
> +    repo = "ITKSimpleITKFilters";
> +    rev = "bb896868fc6480835495d0da4356d5db009592a6";

How is that commit determined? Seems to be a general thing. Also we skills nice this variable into a let in to not accidentally turn it into a bash variable
