From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyvis: init at 2021-04-29
Date: Wed, 23 Jun 2021 12:52:44 +0000
Message-ID: <127811.rc657065255@nixpkgs.nixlore.dev>
In-Reply-To: <127811.rc656882189@nixpkgs.nixlore.dev>
References: <127811@nixpkgs.nixlore.dev> <127811.rc656882189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127811#discussion_r657065255
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvis/default.nix b/pkgs/development/python-modules/pyvis/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, jinja2
> +, ipython
> +, jsonpickle
> +, numpy }:
> +
> +buildPythonPackage rec {
> +  pname = "pyvis";
> +  version = "2021-04-29";

Done.
