From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add meshio, expose gmsh python api, add exdown, and add pygmsh
Date: Fri, 27 Nov 2020 22:09:35 +0000
Message-ID: <100135.rc531796367@nixpkgs.nixlore.dev>
In-Reply-To: <100135.rc531793410@nixpkgs.nixlore.dev>
References: <100135@nixpkgs.nixlore.dev> <100135.rc531793410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100135#discussion_r531796367
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gmsh/default.nix b/pkgs/development/python-modules/gmsh/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv
> +, buildPythonPackage
> +, substituteAll
> +, pkgs

I have not gotten around to updating this since figuring out the right way to do it [here](https://github.com/NixOS/nixpkgs/pull/103554).
