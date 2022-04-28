From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Thu, 28 Apr 2022 12:15:21 +0000
Message-ID: <170618.rc860818069@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.1c2c2009fc66@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.1c2c2009fc66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r860818069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fonttools/default.nix b/pkgs/development/python-modules/fonttools/default.nix
> @@ -72,6 +73,7 @@ buildPythonPackage rec {
>      "Tests/ufoLib"
>    ];
>  
> +  nativeBuildInputs = [ setuptools-scm ];

pythonImportsCheck missing and nativeBuildInputs goes after src and before checkInputs.
