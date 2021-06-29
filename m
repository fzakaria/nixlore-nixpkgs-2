From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xml2rfc: Fix dependencies
Date: Tue, 29 Jun 2021 18:30:50 +0000
Message-ID: <108210.rc660867378@nixpkgs.nixlore.dev>
In-Reply-To: <108210.patch.f3d0b31a3f57@nixpkgs.nixlore.dev>
References: <108210@nixpkgs.nixlore.dev> <108210.patch.f3d0b31a3f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108210#discussion_r660867378
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xml2rfc/default.nix b/pkgs/development/python-modules/xml2rfc/default.nix
> @@ -1,11 +1,11 @@
> [...]
> +{ stdenv, fetchPypi, buildPythonPackage, pythonAtLeast, intervaltree, pyflakes, requests, lxml, google-i18n-address
> +, pycountry, html5lib, six, kitchen, pypdf2, dict2xml, weasyprint, pyyaml, jinja2, ConfigArgParse, appdirs
>  }:
>  
>  buildPythonPackage rec {
>    pname = "xml2rfc";
>    version = "3.5.0";
> +  disabled = pythonAtLeast "3.9";

@SuperSandro2000 Do you remember why you set this?
