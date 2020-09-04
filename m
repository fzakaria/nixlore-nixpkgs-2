From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt5: 5.14.2 -> 5.15.0
Date: Fri, 04 Sep 2020 10:16:36 +0000
Message-ID: <96619.rc483526159@nixpkgs.nixlore.dev>
In-Reply-To: <96619.patch.90a8f44eebd6@nixpkgs.nixlore.dev>
References: <96619@nixpkgs.nixlore.dev> <96619.patch.90a8f44eebd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96619#discussion_r483526159
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -312,7 +311,6 @@ stdenv.mkDerivation {
>          [
>            "-${lib.optionalString (compareVersion "5.9.0" < 0) "no-"}rpath"
> 
> -          "-system-xcb"

Have these configuration changes been tested with Qt 5.12 and Qt 5.14?
