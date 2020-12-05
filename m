From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixjson: init at 1.1.1
Date: Sat, 05 Dec 2020 19:25:58 +0000
Message-ID: <106004.rc536877541@nixpkgs.nixlore.dev>
In-Reply-To: <106004.r545643577@nixpkgs.nixlore.dev>
References: <106004@nixpkgs.nixlore.dev> <106004.r545643577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106004#discussion_r536877541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -516,7 +516,7 @@ let
>      stdenv.mkDerivation {
>        name = "node-shell-${name}-${version}";
>  
> -      buildInputs = [ python nodejs ] ++ stdenv.lib.optional (stdenv.isLinux) util-linux ++ buildInputs;
> +      buildInputs = [ python nodejs ] ++ stdenv.lib.optional (stdenv.isLinux) utillinux ++ buildInputs;

Please revert the changes in this file.
