From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cosmopolitan: refactor
Date: Tue, 29 Mar 2022 23:51:58 +0000
Message-ID: <166277.rc837997942@nixpkgs.nixlore.dev>
In-Reply-To: <166277.patch.9f4b404b5cb1@nixpkgs.nixlore.dev>
References: <166277@nixpkgs.nixlore.dev> <166277.patch.9f4b404b5cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166277#discussion_r837997942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cosmoc/default.nix b/pkgs/development/tools/cosmoc/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, lib, cosmopolitan }:
> +
> +stdenv.mkDerivation {
> +  name = "cosmoc";

Please use pname and version. version can probably be inherited from cosmopolitan.
