From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Thu, 27 May 2021 02:36:47 +0000
Message-ID: <124299.rc640247036@nixpkgs.nixlore.dev>
In-Reply-To: <124299.patch.103d945f801a@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev> <124299.patch.103d945f801a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r640247036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qmapshack/default.nix b/pkgs/applications/gis/qmapshack/default.nix
> @@ -20,13 +20,6 @@ mkDerivation rec {
>      "-DROUTINO_XML_PATH=${routino}/share/routino"
>    ];
>  
> -  patches = [
> -    "${src}/FindPROJ4.patch"
> -
> -    # Support QuaZip 1.x.
> -    ./pr350-support-quazip-1x.patch

Please delete this file.
