From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Sat, 08 Jul 2023 03:29:35 +0000
Message-ID: <241741.rc1256861367@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1256826873@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1256826873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1256861367
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.9.1.nix b/pkgs/development/compilers/zig/0.9.1.nix
> @@ -74,6 +74,11 @@ stdenv.mkDerivation rec {
>      runHook postCheck
>    '';
>  
> +  passthru.buildZigPackage = import ../../../build-support/zig/build-zig-package/default.nix {

How would I export the zig version with finalAttrs? @AndersonTorres
