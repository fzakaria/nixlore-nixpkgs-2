From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysubs2: init at 1.6.1
Date: Thu, 29 Jun 2023 06:46:00 +0000
Message-ID: <238877.rc1246183354@nixpkgs.nixlore.dev>
In-Reply-To: <238877.patch.cc6cb7058303@nixpkgs.nixlore.dev>
References: <238877@nixpkgs.nixlore.dev> <238877.patch.cc6cb7058303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238877#discussion_r1246183354
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysubs2/default.nix b/pkgs/development/python-modules/pysubs2/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov
> +    mypy
> +  ];
> +

Please add `pythonImportsCheck`.
