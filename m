From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_blackfire:_2.8.1_=E2=86=92_2.10.0?=
Date: Thu, 18 Aug 2022 21:53:44 +0000
Message-ID: <186922.rc949633319@nixpkgs.nixlore.dev>
In-Reply-To: <186922.rc946765604@nixpkgs.nixlore.dev>
References: <186922@nixpkgs.nixlore.dev> <186922.rc946765604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186922#discussion_r949633319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -8,37 +8,11 @@
> [...]
> -in
>  stdenv.mkDerivation rec {
>    pname = "blackfire";
> -  inherit version;
> +  version = "2.10.0";
>  
> -  src = sources.${stdenv.hostPlatform.system};
> +  src = passthru.sources.${stdenv.hostPlatform.system};

IIRC throw can be handled by nixpkgs-update through presumable tryEval unlike a syntax error.
