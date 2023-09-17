From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pmdarima: init at 2.0.3
Date: Sun, 17 Sep 2023 17:26:20 +0000
Message-ID: <255700.rc1328120809@nixpkgs.nixlore.dev>
In-Reply-To: <255700.rc1328115993@nixpkgs.nixlore.dev>
References: <255700@nixpkgs.nixlore.dev> <255700.rc1328115993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255700#discussion_r1328120809
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pmdarima/default.nix b/pkgs/development/python-modules/pmdarima/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "--deselect=pmdarima/datasets/tests/test_load_datasets.py::test_load_from_web"
> +  ];
> +
> +  pythonImportsCheck = [ "pmdarima" ];
> +
> +  meta = with lib; {
> +    description = "A statistical library designed to fill the void in Python's time series analysis capabilities, including the equivalent of R's auto.arima function";
> +    homepage = "https://github.com/alkaline-ml/pmdarima";

Interesting, I used `nix-init` to generate the first version of `default.nix` and it didn't produce the changelog attr here 🤔
