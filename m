From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mod_python: 3.5.0 -> unstable-2022-10-18, mod_wsgi2: remove, mod_wsgi: refactor derivation
Date: Fri, 23 Dec 2022 20:19:57 +0000
Message-ID: <207464.rc1056634207@nixpkgs.nixlore.dev>
In-Reply-To: <207464.patch.48ba7f97df51@nixpkgs.nixlore.dev>
References: <207464@nixpkgs.nixlore.dev> <207464.patch.48ba7f97df51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207464#discussion_r1056634207
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_python/default.nix b/pkgs/servers/http/apache-modules/mod_python/default.nix
> @@ -1,36 +1,32 @@
> -{ lib, stdenv, fetchurl, apacheHttpd, python2, libintl }:
> +{ lib, stdenv, fetchFromGitHub, apacheHttpd, python3, libintl }:
>  
>  stdenv.mkDerivation rec {
>    pname = "mod_python";
> -  version = "3.5.0";
> +  version = "unstable-2022-10-18";

Upstream recommends usage of `master` branch, see https://modpython.org/:

> Mod_python is going to be maintained on Github from here on. There is no plan for additional releases, the latest code is the [master](https://github.com/grisha/mod_python) branch, which will be kept as stable as possible. For issues and questions please use Github.
