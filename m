From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.dirty-equals: 0.5.0 -> 0.6.0
Date: Wed, 31 Jan 2024 20:07:36 +0000
Message-ID: <241112.rc1473404664@nixpkgs.nixlore.dev>
In-Reply-To: <241112.rc1472117985@nixpkgs.nixlore.dev>
References: <241112@nixpkgs.nixlore.dev> <241112.rc1472117985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241112#discussion_r1473404664
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-examples/default.nix b/pkgs/development/python-modules/pytest-examples/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  buildInputs = [
> +    pytest
> +  ];
> +
> +  propagatedBuildInputs = [
> +    black
> +    ruff

fixed in https://github.com/NixOS/nixpkgs/pull/285350
