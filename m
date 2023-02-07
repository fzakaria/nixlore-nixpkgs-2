From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cmaes: init at 0.9.1
Date: Tue, 07 Feb 2023 07:45:39 +0000
Message-ID: <215069.rc1098288537@nixpkgs.nixlore.dev>
In-Reply-To: <215069.patch.1cbf2286b9e8@nixpkgs.nixlore.dev>
References: <215069@nixpkgs.nixlore.dev> <215069.patch.1cbf2286b9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215069#discussion_r1098288537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmaes/default.nix b/pkgs/development/python-modules/cmaes/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook hypothesis ];
> +
> +  pythonImportsCheck = [ "cmaes" ];
> +
> +  meta = with lib; {
> +    description = "Python library for CMA evolution strategy";
> +    homepage = "https://pypi.org/project/cmaes";

```suggestion
    homepage = "https://github.com/CyberAgentAILab/cmaes";
```
