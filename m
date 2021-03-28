From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodepy-runtime: init at 1.7.3; pythonPackages.localimport: init at 1.7.3
Date: Sun, 28 Mar 2021 05:52:28 +0000
Message-ID: <117856.rc602835685@nixpkgs.nixlore.dev>
In-Reply-To: <117856.patch.d9ed5352d786@nixpkgs.nixlore.dev>
References: <117856@nixpkgs.nixlore.dev> <117856.patch.d9ed5352d786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117856#discussion_r602835685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nodepy-runtime/default.nix b/pkgs/development/python-modules/nodepy-runtime/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    localimport
> +    pathlib2
> +    six
> +  ];
> +

Missing pythonImportsCheck and checkPhase.
