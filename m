From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydeck: init at 0.7.0
Date: Sun, 26 Sep 2021 17:22:02 +0000
Message-ID: <139542.rc716235085@nixpkgs.nixlore.dev>
In-Reply-To: <139542.patch.4227daf9f04d@nixpkgs.nixlore.dev>
References: <139542@nixpkgs.nixlore.dev> <139542.patch.4227daf9f04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139542#discussion_r716235085
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeck/default.nix b/pkgs/development/python-modules/pydeck/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonApplication, fetchPypi, pkgs }:
> +
> +buildPythonApplication rec {
> +  pname = "pydeck";
> +  version = "0.7.0";
> +
> +  src = pkgs.python3Packages.fetchPypi {

You don't need to qualify this with `pkgs.python3Packages.` if you're also taking it as a direct argument above :point_up:
