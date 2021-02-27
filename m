From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graphtage: init at 0.2.5
Date: Sat, 27 Feb 2021 17:38:16 +0000
Message-ID: <114546.rc584164722@nixpkgs.nixlore.dev>
In-Reply-To: <114546.patch.18f312229567@nixpkgs.nixlore.dev>
References: <114546@nixpkgs.nixlore.dev> <114546.patch.18f312229567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114546#discussion_r584164722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json5/default.nix b/pkgs/development/python-modules/json5/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-VkJnZG1BuC49/jJuwObbqAF48CtbWU9rDEYW4Dg0w4U=";
> +  };
> +
> +  checkInputs = [
> +    hypothesis
> +    pytestCheckHook
> +  ];

Missing pythonImportsCheck.
