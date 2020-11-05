From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Thu, 05 Nov 2020 22:16:10 +0000
Message-ID: <102764.rc518403036@nixpkgs.nixlore.dev>
In-Reply-To: <102764.rc517657215@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.rc517657215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r518403036
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pass-secret-service/default.nix b/pkgs/applications/misc/pass-secret-service/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, python3 }:
> +
> +with stdenv.lib;
> +with python3.pkgs;
> +
> +buildPythonApplication rec {
> +  pname = "pass_secret_service";

Had a look among the python packages and there does indeed seem to be a number of packages with `_` in their name so I'll close this comment since there is precedent for using underscores.
