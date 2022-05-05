From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nbclient: run tests
Date: Thu, 05 May 2022 16:09:58 +0000
Message-ID: <171591.rc866081685@nixpkgs.nixlore.dev>
In-Reply-To: <171591.rc865502712@nixpkgs.nixlore.dev>
References: <171591@nixpkgs.nixlore.dev> <171591.rc865502712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171591#discussion_r866081685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbclient/default.nix b/pkgs/development/python-modules/nbclient/default.nix
> @@ -1,9 +1,19 @@
> [...]
> +, pytestCheckHook
> +, xmltodict
> +, nbconvert
> +, ipywidgets
>  }:
>  
> -buildPythonPackage rec {
> +let nbclient = buildPythonPackage rec {

And I didn't know how to get the package attribute. Just oldAttr maybe?
