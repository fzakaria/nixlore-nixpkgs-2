From: "jupblb" <jupblb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pandoc: init at 2.4
Date: Fri, 09 Jun 2023 12:43:35 +0000
Message-ID: <222053.rc1224253865@nixpkgs.nixlore.dev>
In-Reply-To: <222053.rc1141460146@nixpkgs.nixlore.dev>
References: <222053@nixpkgs.nixlore.dev> <222053.rc1141460146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222053#discussion_r1224253865
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandoc/default.nix b/pkgs/development/python-modules/pandoc/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, lib
> +, plumbum
> +, ply
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pandoc";
> +  version = "2.3";

It seems python 3.7 is no longer maintained in nixpkgs. I'll drop the `disabled` attribute.
