From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soco-cli: init at 0.4.21
Date: Sun, 10 Oct 2021 10:23:44 +0000
Message-ID: <139649.rc725615450@nixpkgs.nixlore.dev>
In-Reply-To: <139649.patch.30cd9597bb4f@nixpkgs.nixlore.dev>
References: <139649@nixpkgs.nixlore.dev> <139649.patch.30cd9597bb4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139649#discussion_r725615450
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rangehttpserver/default.nix b/pkgs/development/python-modules/rangehttpserver/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "18m79vh693ahd8z3x34naifflz675wyqnlrmiz9630acs0ha8iyf";
> +  };
> +
> +  # Tests never complete.
> +  doCheck = false;

Please add `pythonImportsCheck`.
