From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Wed, 02 Aug 2023 17:02:21 +0000
Message-ID: <244209.rc1282193493@nixpkgs.nixlore.dev>
In-Reply-To: <244209.patch.e206cf41b49c@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev> <244209.patch.e206cf41b49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#discussion_r1282193493
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
> @@ -68,10 +64,10 @@ buildPythonPackage rec {
> [...]
>    meta = with lib; {
> -    changelog = "https://github.com/jupyterlab/jupyterlab/releases/tag/v${version}";
> +    changelog = "https://github.com/jupyterlab/jupyterlab/blob/v${version}/CHANGELOG.md";
>      description = "Jupyter lab environment notebook server extension";
> -    license = with licenses; [ bsd3 ];
> +    license = licenses.bsd3;
>      homepage = "https://jupyter.org/";
> -    maintainers = with maintainers; [ zimbatm ];

@zimbatm Would you like to be a member of `teams.jupyter`?
