From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: clarify license and remove unRAR code from src drv
Date: Wed, 16 Mar 2022 13:38:27 +0000
Message-ID: <164160.rc828020117@nixpkgs.nixlore.dev>
In-Reply-To: <164160.rc828017641@nixpkgs.nixlore.dev>
References: <164160@nixpkgs.nixlore.dev> <164160.rc828017641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164160#discussion_r828020117
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/p7zip/default.nix b/pkgs/tools/archivers/p7zip/default.nix
> @@ -46,13 +52,20 @@ stdenv.mkDerivation rec {
>  
>    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=c++11-narrowing";
>  
> -  meta = {
> +  passthru.updateScript = ./update/update.sh;

:facepalm: 

added
