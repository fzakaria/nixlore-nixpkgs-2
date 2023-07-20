From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tensorflow-datasets: 4.8.2 -> 4.9.2
Date: Thu, 20 Jul 2023 19:20:38 +0000
Message-ID: <243010.rc1269873286@nixpkgs.nixlore.dev>
In-Reply-To: <243010.patch.9209e1ff2e23@nixpkgs.nixlore.dev>
References: <243010@nixpkgs.nixlore.dev> <243010.patch.9209e1ff2e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243010#discussion_r1269873286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/para/default.nix b/pkgs/development/python-modules/para/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-RsMjKunY6p2IbP0IzdESiSICvthkX0C2JVWXukz+8hc=";
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [ nose ];

that should also be nativeCheckInputs
