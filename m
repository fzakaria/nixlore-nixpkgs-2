From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.schemdraw: init at 0.16, add dependencies
Date: Thu, 06 Apr 2023 14:03:15 +0000
Message-ID: <222012.rc1159846575@nixpkgs.nixlore.dev>
In-Reply-To: <222012.rc1159114470@nixpkgs.nixlore.dev>
References: <222012@nixpkgs.nixlore.dev> <222012.rc1159114470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222012#discussion_r1159846575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    setuptools  # needs pkg_resources at runtime
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

> How do you suggest I patch that out?

Yes
