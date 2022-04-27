From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libraw: switch the default back to 0.20
Date: Wed, 27 Apr 2022 12:35:57 +0000
Message-ID: <170108.rc859744340@nixpkgs.nixlore.dev>
In-Reply-To: <170108.patch.255fe81ed63a@nixpkgs.nixlore.dev>
References: <170108@nixpkgs.nixlore.dev> <170108.patch.255fe81ed63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170108#discussion_r859744340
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

There is no such release as 0.20.2.p2. https://github.com/LibRaw/LibRaw/tags
