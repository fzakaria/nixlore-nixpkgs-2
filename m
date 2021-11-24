From: "bratorange" <bratorange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra6 6-0-644-0 -> 6-0-676-0
Date: Wed, 24 Nov 2021 21:35:20 +0000
Message-ID: <147202.rc756433681@nixpkgs.nixlore.dev>
In-Reply-To: <147202.rc756136078@nixpkgs.nixlore.dev>
References: <147202@nixpkgs.nixlore.dev> <147202.rc756136078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147202#discussion_r756433681
X-GitHub-Login: bratorange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/geogebra6.nix b/pkgs/applications/science/math/geogebra/geogebra6.nix
> @@ -18,9 +18,8 @@ let
>      src = fetchurl {
>        urls = [
>          "https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
> -        "https://web.archive.org/web/20210604132845/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"

ahh thank you for doing that. I had a little bit of problems with the archive website recently
