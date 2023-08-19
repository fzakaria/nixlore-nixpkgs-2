From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.matplotlib: add missing build dependencies
Date: Sat, 19 Aug 2023 20:14:12 +0000
Message-ID: <249459.rc1299252198@nixpkgs.nixlore.dev>
In-Reply-To: <249459.rc1299252051@nixpkgs.nixlore.dev>
References: <249459@nixpkgs.nixlore.dev> <249459.rc1299252051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249459#discussion_r1299252198
X-GitHub-Login: tjni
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

It won't be needed in 3.8.0 once it's released: https://github.com/matplotlib/matplotlib/commit/8c7a5829e77695c1f80dc176768ddc4bcc092064
