From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozart2: use default jdk and add mozart2WithGui derivation.
Date: Mon, 20 Jun 2022 11:55:52 +0000
Message-ID: <176892.rc901581467@nixpkgs.nixlore.dev>
In-Reply-To: <176892.rc897117942@nixpkgs.nixlore.dev>
References: <176892@nixpkgs.nixlore.dev> <176892.rc897117942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176892#discussion_r901581467
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mozart/unwrapped.nix b/pkgs/development/compilers/mozart/unwrapped.nix
> @@ -0,0 +1,89 @@
> [...]
> +, tcl
> +, tk
> +}:
> +
> +let stdenv = llvmPackages.stdenv;
> +
> +in stdenv.mkDerivation rec {
> +  pname = "mozart2";

Ok.
