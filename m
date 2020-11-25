From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Wed, 25 Nov 2020 16:29:01 +0000
Message-ID: <104849.rc530501294@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.763d3e827aea@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.763d3e827aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r530501294
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bsdiff/default.nix b/pkgs/tools/compression/bsdiff/default.nix
> @@ -5,12 +5,11 @@ stdenv.mkDerivation rec {
> [...]
>    src = fetchurl {
> -    url    = "https://www.daemonology.net/bsdiff/${pname}-${version}.tar.gz";
> +    url = "https://www.daemonology.net/bsdiff/${pname}-${version}.tar.gz";
>      sha256 = "0j2zm3z271x5aw63mwhr3vymzn45p2vvrlrpm9cz2nywna41b0hq";
>    };
>  
>    buildInputs = [ bzip2 ];
> -  patches = [ ./include-systypes.patch ];

When and why was this patch added and why is it not needed anymore?
