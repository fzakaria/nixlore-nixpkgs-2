From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cargoBuildFlags
Date: Tue, 14 Jul 2020 13:01:32 +0000
Message-ID: <91689.rc454338448@nixpkgs.nixlore.dev>
In-Reply-To: <91689.rc449347873@nixpkgs.nixlore.dev>
References: <91689@nixpkgs.nixlore.dev> <91689.rc449347873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91689#discussion_r454338448
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -199,7 +199,7 @@ stdenv.mkDerivation (args // {
>        -executable ! \( -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" \))
>    '';
>  
> -  checkPhase = args.checkPhase or (let
> +  installCheckPhase = args.checkPhase or (let

I'm trying to fix the original problem in a different way atm to get this patch reverted btw.
