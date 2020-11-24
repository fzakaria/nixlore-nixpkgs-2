From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Tue, 24 Nov 2020 02:32:06 +0000
Message-ID: <103941.rc529158020@nixpkgs.nixlore.dev>
In-Reply-To: <103941.rc523838779@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev> <103941.rc523838779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#discussion_r529158020
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnest2d/default.nix b/pkgs/development/libraries/libnest2d/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, cmake, clipper, nlopt, boost, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  version = "4.8.0";
> +  pname = "libnest2d";
> +  format = "other";

`format = "other"` is only for `buildPythonPackage` as far as I know.
