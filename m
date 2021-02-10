From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nmigen: update to current git HEAD
Date: Wed, 10 Feb 2021 09:32:27 +0000
Message-ID: <112614.rc573574455@nixpkgs.nixlore.dev>
In-Reply-To: <112614.patch.6f1319a4d6da@nixpkgs.nixlore.dev>
References: <112614@nixpkgs.nixlore.dev> <112614.patch.6f1319a4d6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112614#discussion_r573574455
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

Can we use patchShebangs instead?
