From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnat: 9 -> 11; update AdaCore packages
Date: Mon, 01 Nov 2021 15:13:56 +0000
Message-ID: <144108.rc740291324@nixpkgs.nixlore.dev>
In-Reply-To: <144108.rc740196157@nixpkgs.nixlore.dev>
References: <144108@nixpkgs.nixlore.dev> <144108.rc740196157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144108#discussion_r740291324
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ada/gnatcoll/bindings.nix b/pkgs/development/libraries/ada/gnatcoll/bindings.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
>  
>    buildPhase = ''
>      runHook preBuild
> -    python3 ${component}/setup.py build $buildFlags
> +    python3 ${component}/setup.py build --prefix $out $buildFlags

Done.
