From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix dcmkt build
Date: Wed, 11 Jan 2023 19:28:19 +0000
Message-ID: <206265.rc1067380305@nixpkgs.nixlore.dev>
In-Reply-To: <206265.patch.5d2936b3da2d@nixpkgs.nixlore.dev>
References: <206265@nixpkgs.nixlore.dev> <206265.patch.5d2936b3da2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206265#discussion_r1067380305
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/dcmtk/default.nix b/pkgs/applications/science/medicine/dcmtk/default.nix
> @@ -14,8 +15,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ libpng zlib libtiff libxml2 openssl libiconv ];
>  
> +  patches = [ ./0001-Fix-cmake.patch ];

Please add a comment next to the patch that links to the upstream PR.
