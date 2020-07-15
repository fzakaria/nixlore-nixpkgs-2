From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routino: enable on darwin
Date: Wed, 15 Jul 2020 17:22:23 +0000
Message-ID: <93085.rc455211184@nixpkgs.nixlore.dev>
In-Reply-To: <93085.rc454190656@nixpkgs.nixlore.dev>
References: <93085@nixpkgs.nixlore.dev> <93085.rc454190656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93085#discussion_r455211184
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/routino/default.nix b/pkgs/tools/misc/routino/default.nix
> @@ -9,19 +9,33 @@ stdenv.mkDerivation rec {
> [...]
> +
>    nativeBuildInputs = [ perl ];
>  
>    buildInputs = [ zlib bzip2 ];
>  
>    outputs = [ "out" "doc" ];
>  
> +  preConfigure = "LD=$CC";

Good point, updated.
