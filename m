From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.importlib-resources: use version 3.3.1 for python2
Date: Fri, 30 Apr 2021 04:50:45 +0000
Message-ID: <121047.rc623606646@nixpkgs.nixlore.dev>
In-Reply-To: <121047.patch.c14d9e4ec8b5@nixpkgs.nixlore.dev>
References: <121047@nixpkgs.nixlore.dev> <121047.patch.c14d9e4ec8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121047#discussion_r623606646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-resources/2.nix b/pkgs/development/python-modules/importlib-resources/2.nix
> @@ -0,0 +1,37 @@
> [...]
> +  checkPhase = ''
> +    ${python.interpreter} -m unittest discover
> +  '';
> +
> +  meta = with lib; {
> +    description = "Read resources from Python packages";
> +    homepage = "https://importlib-resources.readthedocs.io/";
> +    license = licenses.asl20;

Missing maintainer.
