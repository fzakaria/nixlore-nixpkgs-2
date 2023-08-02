From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Wed, 02 Aug 2023 17:02:10 +0000
Message-ID: <244209.rc1282193322@nixpkgs.nixlore.dev>
In-Reply-To: <244209.patch.1f820d2c571e@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev> <244209.patch.1f820d2c571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#discussion_r1282193322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
> @@ -103,9 +112,10 @@ buildPythonPackage rec {
>    __darwinAllowLocalNetworking = true;
>  
>    meta = with lib; {
> +    changelog = "https://github.com/jupyter-server/jupyter_server/blob/v${version}/CHANGELOG.md";
>      description = "The backend—i.e. core services, APIs, and REST endpoints—to Jupyter web applications";
>      homepage = "https://github.com/jupyter-server/jupyter_server";
>      license = licenses.bsdOriginal;
> -    maintainers = [ maintainers.elohmeier ];

@elohmeier Would you like to be a member of `teams.jupyter`?
