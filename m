From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleprompter: 2.3.4 -> 2.4.0
Date: Wed, 28 Oct 2020 13:31:13 +0000
Message-ID: <101844.rc513443449@nixpkgs.nixlore.dev>
In-Reply-To: <101844.patch.9bb8fdf84299@nixpkgs.nixlore.dev>
References: <101844@nixpkgs.nixlore.dev> <101844.patch.9bb8fdf84299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101844#discussion_r513443449
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/teleprompter/default.nix b/pkgs/applications/misc/teleprompter/default.nix
> @@ -5,11 +5,11 @@ let
> [...]
>    pname = "teleprompter";
> -  version = "2.3.4";
> +  version = "2.4.0";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/teleprompter-imaginary-films/imaginary-${pname}-${version}-64bit.tar.gz";
> -    sha256 = "084ml2l3qg46bsazaapyxdx4zavvxp0j4ycsdpdwk3f94g9xb120";
> +    url = "mirror://asourceforge/teleprompter-imaginary-films/imaginary-${pname}-${version}-64bit.tar.gz";

why did you change this to `asourceforge` from `sourceforge`?
