From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-core: init at 2.3.0
Date: Tue, 18 Jul 2023 02:50:20 +0000
Message-ID: <243864.rc1266124343@nixpkgs.nixlore.dev>
In-Reply-To: <243864.rc1264755293@nixpkgs.nixlore.dev>
References: <243864@nixpkgs.nixlore.dev> <243864.rc1264755293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243864#discussion_r1266124343
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "pydantic_core" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    hypothesis
> +    pytest-benchmark

Done so in [force-push](https://github.com/NixOS/nixpkgs/compare/e6488e846cee733f352ed57c2415b9e5a1bf25db..173deded1e38c279baabe88a448e657ffc595edd). Also removed the typing-extensions relaxation after [the update has been merged into staging](https://github.com/NixOS/nixpkgs/pull/243861), already.
