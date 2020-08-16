From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk4: 4.13.2 -> 4.13.3
Date: Sun, 16 Aug 2020 17:55:19 +0000
Message-ID: <94631.rc471140272@nixpkgs.nixlore.dev>
In-Reply-To: <94631.rc471112977@nixpkgs.nixlore.dev>
References: <94631@nixpkgs.nixlore.dev> <94631.rc471112977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94631#discussion_r471140272
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/itk/4.x.nix b/pkgs/development/libraries/itk/4.x.nix
> @@ -1,11 +1,12 @@
> [...]
> -  name = "itk-4.13.2";
> +  pname = "itk";
> +  version = "4.13.3";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/itk/InsightToolkit-4.13.2.tar.xz";
> -    sha256 = "19cgfpd63gqrvc3m27m394gy2d7w79g5y6lvznb5qqr49lihbgns";
> +  src = fetchzip {

Sure, switched to `fetchFromGitHub` like default ITK.
