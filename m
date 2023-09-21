From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-reverse: init at 1.7.0
Date: Thu, 21 Sep 2023 12:37:10 +0000
Message-ID: <256474.rc1332984823@nixpkgs.nixlore.dev>
In-Reply-To: <256474.rc1332979176@nixpkgs.nixlore.dev>
References: <256474@nixpkgs.nixlore.dev> <256474.rc1332979176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256474#discussion_r1332984823
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-reverse/default.nix b/pkgs/development/python-modules/pytest-reverse/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [ pytest ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];

fixed
