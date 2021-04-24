From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: 2019.10.17.01 -> 2021.01.12.01
Date: Sat, 24 Apr 2021 18:08:58 +0000
Message-ID: <119247.rc619690539@nixpkgs.nixlore.dev>
In-Reply-To: <119247.rc618554993@nixpkgs.nixlore.dev>
References: <119247@nixpkgs.nixlore.dev> <119247.rc618554993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119247#discussion_r619690539
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buck/default.nix b/pkgs/development/tools/build-managers/buck/default.nix
> @@ -17,20 +17,21 @@ stdenv.mkDerivation rec {
>      grep -l -r '/bin/bash' --null | xargs -0 sed -i -e "s!/bin/bash!${bash}/bin/bash!g"
>    '';
>  
> -  buildInputs = [ jdk ant python2 watchman python2Packages.pywatchman ];
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper python3 jdk11 ant watchman ];

Created #120557 for that issue
