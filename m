From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prusa-slicer: 2.5.2 -> 2.6.0
Date: Fri, 30 Jun 2023 13:20:16 +0000
Message-ID: <238921.rc1247858190@nixpkgs.nixlore.dev>
In-Reply-To: <238921.patch.d782cb621916@nixpkgs.nixlore.dev>
References: <238921@nixpkgs.nixlore.dev> <238921.patch.d782cb621916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238921#discussion_r1247858190
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanosvg/default.nix b/pkgs/development/libraries/nanosvg/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "9da543e8329fdd81b64eb48742d8ccb09377aed1";
> +    hash = "sha256-VOiN6583DtzGYPRkl19VG2QvSzl4T9HaynBuNcvZf94=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "Simple stupid SVG parser ";

trailing space here, apparently because their github description has that xD
