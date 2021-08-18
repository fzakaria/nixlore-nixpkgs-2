From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zeep: 4.0.0 -> 4.1.0
Date: Wed, 18 Aug 2021 22:06:28 +0000
Message-ID: <134667.rc691636631@nixpkgs.nixlore.dev>
In-Reply-To: <134667.patch.db20bd963b77@nixpkgs.nixlore.dev>
References: <134667@nixpkgs.nixlore.dev> <134667.patch.db20bd963b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134667#discussion_r691636631
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pytest-mock
> +    pytestCheckHook
> +  ];
> +
> + pythonImportsCheck = [ "platformdirs" ];
> +
> +  meta = with lib; {
> +    description = "PPython module for determining appropriate platform-specific directories";

> PPython

typo?
