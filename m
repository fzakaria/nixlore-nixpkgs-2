From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 22 Apr 2021 21:42:34 +0000
Message-ID: <119719.rc618757115@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r618757115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/oniguruma.nix b/pkgs/servers/seafile-server/oniguruma.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "oniguruma";
> +  version = "8.0.4";

Please use unstable-XXXX-XX-XX.
