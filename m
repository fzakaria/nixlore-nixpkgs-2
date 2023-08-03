From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Thu, 03 Aug 2023 14:17:17 +0000
Message-ID: <244209.rc1283274420@nixpkgs.nixlore.dev>
In-Reply-To: <244209.rc1282193493@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev> <244209.rc1282193493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#discussion_r1283274420
X-GitHub-Login: zimbatm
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

I'm not using jupyter, so probably best to remove me
