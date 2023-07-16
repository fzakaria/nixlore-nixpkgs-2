From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-core: init at 2.3.0
Date: Sun, 16 Jul 2023 22:16:37 +0000
Message-ID: <243864.rc1264755260@nixpkgs.nixlore.dev>
In-Reply-To: <243864.patch.a679e38851e7@nixpkgs.nixlore.dev>
References: <243864@nixpkgs.nixlore.dev> <243864.patch.a679e38851e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243864#discussion_r1264755260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    typing-extensions
> +  ];
> +
> +  pythonRelaxDeps = [
> +    # NOTE: bumping typing-extensions to 4.7.1 would

We usually don't comment those things at all
