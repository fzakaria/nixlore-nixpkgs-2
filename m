From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-bayesnet: init at 0.1
Date: Fri, 19 Mar 2021 17:04:35 +0000
Message-ID: <116934.rc597840834@nixpkgs.nixlore.dev>
In-Reply-To: <116934.rc597814009@nixpkgs.nixlore.dev>
References: <116934@nixpkgs.nixlore.dev> <116934.rc597814009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116934#discussion_r597840834
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix b/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  # No tests
> +  doCheck = false;
> +  pythonImportsCheck = [ "sphinxcontrib.bayesnet" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/jluttine/sphinx-bayesnet";
> +    description = "Bayesian networks and factor graphs in Sphinx using TikZ syntax";
> +    license = licenses.gpl3;

`gpl3Only`, I fixed it now, thanks.
