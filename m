From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmerfem: 9.0 -> unstable-2023-02-03
Date: Tue, 25 Apr 2023 01:38:09 +0000
Message-ID: <214654.rc1175929107@nixpkgs.nixlore.dev>
In-Reply-To: <214654.patch.3a39edac8022@nixpkgs.nixlore.dev>
References: <214654@nixpkgs.nixlore.dev> <214654.patch.3a39edac8022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214654#discussion_r1175929107
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -29,19 +29,14 @@ stdenv.mkDerivation rec {
> [...]
>    preConfigure = ''
>      patchShebangs ./
>    '';
>  
> -  patches = [
> -    ./patches/0001-fix-import-of-QPainterPath.patch
> -    ./patches/0002-fem-rename-loopvars-to-avoid-redefinition.patch
> -    ./patches/0003-ignore-qwt_compat.patch

If these patches aren't needed anymore, please remove them
