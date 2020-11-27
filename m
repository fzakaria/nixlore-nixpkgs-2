From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add meshio, expose gmsh python api, add exdown, and add pygmsh
Date: Fri, 27 Nov 2020 21:50:40 +0000
Message-ID: <100135.rc531793410@nixpkgs.nixlore.dev>
In-Reply-To: <100135.patch.adcbf6b2d305@nixpkgs.nixlore.dev>
References: <100135@nixpkgs.nixlore.dev> <100135.patch.adcbf6b2d305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100135#discussion_r531793410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gmsh/default.nix b/pkgs/development/python-modules/gmsh/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv
> +, buildPythonPackage
> +, substituteAll
> +, pkgs

Please do not input pkgs.
