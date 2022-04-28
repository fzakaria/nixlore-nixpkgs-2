From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libraw: switch the default back to 0.20
Date: Thu, 28 Apr 2022 09:50:24 +0000
Message-ID: <170108.rc860699160@nixpkgs.nixlore.dev>
In-Reply-To: <170108.rc859744340@nixpkgs.nixlore.dev>
References: <170108@nixpkgs.nixlore.dev> <170108.rc859744340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170108#discussion_r860699160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraw/default.nix b/pkgs/development/libraries/libraw/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "libraw";
> -  version = "unstable-2021-12-03";
> +  version = "0.20.2.p2";

Normally this is not done because we don't need to rely on package managers parsing version ranges. Also it is very unlikely that this gets updated when the patch count changes and it introduces new versions to repology which don't really exist.
