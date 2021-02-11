From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nmigen: update to current git HEAD
Date: Thu, 11 Feb 2021 01:04:23 +0000
Message-ID: <112614.rc574192637@nixpkgs.nixlore.dev>
In-Reply-To: <112614.rc573574455@nixpkgs.nixlore.dev>
References: <112614@nixpkgs.nixlore.dev> <112614.rc573574455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112614#discussion_r574192637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/symbiyosys/default.nix b/pkgs/applications/science/logic/symbiyosys/default.nix
> @@ -31,6 +31,9 @@ stdenv.mkDerivation {
>  
>      substituteInPlace sbysrc/sby_core.py \
>        --replace '##yosys-program-prefix##' '"${yosys}/bin/"'
> +
> +    substituteInPlace sbysrc/sby.py \

I was just asking incase you forgot about patchShebang.
