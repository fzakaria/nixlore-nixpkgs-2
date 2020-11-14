From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-autoapi: init at version 1.5.1
Date: Sat, 14 Nov 2020 15:21:48 +0000
Message-ID: <98202.rc523430236@nixpkgs.nixlore.dev>
In-Reply-To: <98202.rc520926404@nixpkgs.nixlore.dev>
References: <98202@nixpkgs.nixlore.dev> <98202.rc520926404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98202#discussion_r523430236
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-autoapi/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/readthedocs/sphinx-autoapi";
> +    description = "Sphinx AutoAPI provides 'autodoc' style documentation for multiple programming languages without needing to load, run, or import the project being documented.";

Done. I didn't know about longDescription, thx!
