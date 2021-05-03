From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Mon, 03 May 2021 19:22:59 +0000
Message-ID: <121546.rc625311402@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc625150717@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc625150717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r625311402
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtomcrypt/default.nix b/pkgs/development/libraries/libtomcrypt/default.nix
> @@ -17,14 +17,16 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ libtool libtommath ];
>  
>    postPatch = ''
>      substituteInPlace makefile.shared --replace "LT:=glibtool" "LT:=libtool"
>    '';
>  
>    preBuild = ''
>      makeFlagsArray=(PREFIX=$out \

Done
