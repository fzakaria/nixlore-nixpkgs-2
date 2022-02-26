From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.3.8 -> 22.0.1
Date: Sat, 26 Feb 2022 11:36:10 +0000
Message-ID: <161085.rc815301697@nixpkgs.nixlore.dev>
In-Reply-To: <161085.rc814146665@nixpkgs.nixlore.dev>
References: <161085@nixpkgs.nixlore.dev> <161085.rc814146665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161085#discussion_r815301697
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -118,11 +112,9 @@ self = stdenv.mkDerivation {
>      "-Ddri-search-path=${libglvnd.driverLink}/lib/dri"
>  
>      "-Dplatforms=${concatStringsSep "," eglPlatforms}"
> -    "-Ddri-drivers=${concatStringsSep "," driDrivers}"
>      "-Dgallium-drivers=${concatStringsSep "," galliumDrivers}"
>      "-Dvulkan-drivers=${concatStringsSep "," vulkanDrivers}"
>  
> -    "-Ddri-drivers-path=${placeholder "drivers"}/lib/dri"

Thanks :) I missed some important references when I did a quick grep through the source-code :o
