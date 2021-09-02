From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: use toPythonApplication
Date: Thu, 02 Sep 2021 11:32:17 +0000
Message-ID: <136456.rc700996216@nixpkgs.nixlore.dev>
In-Reply-To: <136456.patch.a53b4cdbab50@nixpkgs.nixlore.dev>
References: <136456@nixpkgs.nixlore.dev> <136456.patch.a53b4cdbab50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136456#discussion_r700996216
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gixy/default.nix b/pkgs/development/python-modules/gixy/default.nix
> @@ -1,11 +1,19 @@
> [...]
> +, cached-property
> +, configargparse
> +, jinja2
> +, pyparsing
> +, six }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +buildPythonApplication rec {

buildPythonPackage
