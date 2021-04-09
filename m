From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.24.1 -> 0.25.0
Date: Fri, 09 Apr 2021 00:31:18 +0000
Message-ID: <118729.rc610232905@nixpkgs.nixlore.dev>
In-Reply-To: <118729.rc608684641@nixpkgs.nixlore.dev>
References: <118729@nixpkgs.nixlore.dev> <118729.rc608684641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118729#discussion_r610232905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tweedledum/default.nix b/pkgs/development/python-modules/tweedledum/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  pythonImportsCheck = [ "tweedledum" ];
> +
> +  # TODO: use pytest, but had issues with finding the correct directories
> +  checkPhase = ''
> +    python -m unittest discover -s ./python/test -t .
> +  '';

Seems like it the package won't work with pytest.
