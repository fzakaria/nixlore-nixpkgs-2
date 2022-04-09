From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.44.0 -> 1.45.2
Date: Sat, 09 Apr 2022 22:11:31 +0000
Message-ID: <168060.rc846685634@nixpkgs.nixlore.dev>
In-Reply-To: <168060.patch.44604a6a165f@nixpkgs.nixlore.dev>
References: <168060@nixpkgs.nixlore.dev> <168060.patch.44604a6a165f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168060#discussion_r846685634
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -20,15 +20,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "grpc";
> -  version = "1.44.0"; # N.B: if you change this, please update:
> +  version = "1.45.2"; # N.B: if you change this, please update:
>      # pythonPackages.grpcio-tools
>      # pythonPackages.grpcio-status

Both updated on python-updates #166489 and failing because they require grpc>=1.45.0, hence the reason for this update.
