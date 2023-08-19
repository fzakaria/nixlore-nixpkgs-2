From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.matplotlib: add missing build dependencies
Date: Sat, 19 Aug 2023 20:13:06 +0000
Message-ID: <249459.rc1299252051@nixpkgs.nixlore.dev>
In-Reply-To: <249459.patch.f26cce3dea8e@nixpkgs.nixlore.dev>
References: <249459@nixpkgs.nixlore.dev> <249459.patch.f26cce3dea8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249459#discussion_r1299252051
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -116,11 +119,14 @@ buildPythonPackage rec {
>      '';
>  
>    nativeBuildInputs = [
> +    certifi
> +    numpy
> +    oldest-supported-numpy

Don't see this one: https://github.com/matplotlib/matplotlib/blob/main/pyproject.toml
