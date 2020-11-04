From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Wed, 04 Nov 2020 16:00:06 +0000
Message-ID: <102764.rc517450933@nixpkgs.nixlore.dev>
In-Reply-To: <102764.patch.efa1a8b5c43a@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.patch.efa1a8b5c43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r517450933
X-GitHub-Login: SuperSandro2000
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
> +  # Official release in PyPI is old, let's use latest from GitHub

Old is not necessarily bad. Does it miss important bug and security fixes or does it not work with the current versions of other software in nixpkgs?
