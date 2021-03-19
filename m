From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-bayesnet: init at 0.1
Date: Fri, 19 Mar 2021 18:50:53 +0000
Message-ID: <116934.rc597906583@nixpkgs.nixlore.dev>
In-Reply-To: <116934.patch.82fa6830d7ae@nixpkgs.nixlore.dev>
References: <116934@nixpkgs.nixlore.dev> <116934.patch.82fa6830d7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116934#discussion_r597906583
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix b/pkgs/development/python-modules/sphinxcontrib-bayesnet/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0x1kisvj7221cxfzmwplx3xlwbavl636fpncnjh7gghp1af71clw";
> +  };
> +
> +  propagatedBuildInputs = [ sphinx sphinxcontrib-tikz ];
> +
> +  # No tests
> +  doCheck = false;
> +  pythonImportsCheck = [ "sphinxcontrib.bayesnet" ];

Does the namespaced package require special handling? /cc @jonringer
