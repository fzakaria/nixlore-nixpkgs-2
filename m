From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Sat, 18 Jun 2022 21:02:02 +0000
Message-ID: <178171.rc901015593@nixpkgs.nixlore.dev>
In-Reply-To: <178171.patch.e45d0464d501@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.patch.e45d0464d501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r901015593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -93,16 +93,6 @@ qtModule rec {
>    # which cannot be set at the same time as -Wformat-security
>    hardeningDisable = [ "format" ];
>  
> -  patches = [
> -    # drop UCHAR_TYPE override to fix build with system ICU
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
