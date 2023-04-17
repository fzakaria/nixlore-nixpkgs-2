From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacup: init at 1.1.0
Date: Mon, 17 Apr 2023 18:45:43 +0000
Message-ID: <224420.rc1169142234@nixpkgs.nixlore.dev>
In-Reply-To: <224420.rc1163839675@nixpkgs.nixlore.dev>
References: <224420@nixpkgs.nixlore.dev> <224420.rc1163839675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224420#discussion_r1169142234
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pacup/default.nix b/pkgs/development/python-modules/pacup/default.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  poetry2nix,
> +  python,
> +  fetchFromGitHub,
> +}:
> +poetry2nix.mkPoetryApplication rec {

Ok, I replaced it with buildPythonPackage, specifying `format ="pyproject";`
