From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Tue, 10 May 2022 09:36:30 +0000
Message-ID: <172300.rc869031435@nixpkgs.nixlore.dev>
In-Reply-To: <172300.patch.defebc5bb9a7@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.patch.defebc5bb9a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r869031435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-deprecate/default.nix b/pkgs/development/python-modules/py-deprecate/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchFromGitHub
> +, pytestCheckHook
> +, scikit-learn
> +, pytorch
> +}:
> +
> +let
> +  pname = "pyDeprecate";

Please normalise the name.
