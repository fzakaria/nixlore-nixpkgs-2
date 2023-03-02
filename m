From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Thu, 02 Mar 2023 14:35:31 +0000
Message-ID: <219155.rc1123196681@nixpkgs.nixlore.dev>
In-Reply-To: <219155.rc1123072800@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.rc1123072800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1123196681
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsoup/3.x.nix b/pkgs/development/libraries/libsoup/3.x.nix
> @@ -22,25 +25,23 @@ stdenv.mkDerivation rec {
> [...]
>    src = fetchurl {
>      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
>      sha256 = "sha256-g2c8aFuRD7fTnx8o7uWvvvtxwFeY/DUKw78biF4e+qE=";
>    };
>  
> -  depsBuildBuild = [
> -    pkg-config
> -  ];

Whoops, thanks for catching.
