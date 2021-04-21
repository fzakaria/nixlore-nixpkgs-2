From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.kaitaistruct: add compression functionality
Date: Wed, 21 Apr 2021 00:49:52 +0000
Message-ID: <119992.rc617127617@nixpkgs.nixlore.dev>
In-Reply-To: <119992.patch.d043a23408f2@nixpkgs.nixlore.dev>
References: <119992@nixpkgs.nixlore.dev> <119992.patch.d043a23408f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119992#discussion_r617127617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaitaistruct/default.nix b/pkgs/development/python-modules/kaitaistruct/default.nix
> @@ -1,5 +1,19 @@
> -{ lib, buildPythonPackage, fetchPypi }:
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, fetchFromGitHub
> +, withCompress ? false

Maybe we should enable that by default.
