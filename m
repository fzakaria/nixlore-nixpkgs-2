From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysubs2: init at 1.6.1
Date: Sun, 02 Jul 2023 22:25:00 +0000
Message-ID: <238877.rc1249842149@nixpkgs.nixlore.dev>
In-Reply-To: <238877.rc1247327947@nixpkgs.nixlore.dev>
References: <238877@nixpkgs.nixlore.dev> <238877.rc1247327947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238877#discussion_r1249842149
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysubs2/default.nix b/pkgs/development/python-modules/pysubs2/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    setuptools
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pythonImportsCheckHook
> +  ];
> +

Ah, should have read the docs more carefully. My bad :)
