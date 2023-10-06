From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Fri, 06 Oct 2023 17:37:53 +0000
Message-ID: <240329.rc1349139114@nixpkgs.nixlore.dev>
In-Reply-To: <240329.patch.6be18c387c86@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.patch.6be18c387c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1349139114
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anitopy/default.nix b/pkgs/development/python-modules/anitopy/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, python3Packages, buildPythonPackage, fetchFromGitHub }:
> +python3Packages.buildPythonPackage rec {
> +  pname = "anitopy";
> +  version = "2.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "igorcmoura";
> +    repo = "${pname}";

and this
