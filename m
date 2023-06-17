From: "mistydemeo" <mistydemeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmp: 4.1.0 -> 4.2.0
Date: Sat, 17 Jun 2023 20:22:21 +0000
Message-ID: <238164.rc1233127586@nixpkgs.nixlore.dev>
In-Reply-To: <238164.rc1232981719@nixpkgs.nixlore.dev>
References: <238164@nixpkgs.nixlore.dev> <238164.rc1232981719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238164#discussion_r1233127586
X-GitHub-Login: mistydemeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/xmp/default.nix b/pkgs/applications/audio/xmp/default.nix
> @@ -1,15 +1,17 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/${pname}/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "17i8fc7x7yn3z1x963xp9iv108gxfakxmdgmpv3mlm438w3n3g8x";
> +  src = fetchFromGitHub {
> +    owner = "libxmp";
> +    repo = "xmp-cli";
> +    rev = "${pname}-${version}";
> +    sha256 = "sha256-037k1rFjGR6XFtr08bzs4zVz+GyUGuuutuWFlNEuATA=";

OK, changed!
