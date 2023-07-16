From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic-core: init at 2.3.0
Date: Sun, 16 Jul 2023 22:23:32 +0000
Message-ID: <243864.rc1264755970@nixpkgs.nixlore.dev>
In-Reply-To: <243864.rc1264755260@nixpkgs.nixlore.dev>
References: <243864@nixpkgs.nixlore.dev> <243864.rc1264755260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243864#discussion_r1264755970
X-GitHub-Login: blaggacao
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

Removed in [force-push](https://github.com/NixOS/nixpkgs/compare/951c4557822991b5c27b5d4819a091b9b956618a..4902a0946c02feef94b1a3b5578a13a611925694)
