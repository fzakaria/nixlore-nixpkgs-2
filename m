From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonRelaxDepsHook: init
Date: Fri, 29 Apr 2022 06:34:10 +0000
Message-ID: <170813.rc861492158@nixpkgs.nixlore.dev>
In-Reply-To: <170813.r957291262@nixpkgs.nixlore.dev>
References: <170813@nixpkgs.nixlore.dev> <170813.r957291262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170813#discussion_r861492158
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/wheel-deps-versions-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-deps-versions-hook.sh
> @@ -0,0 +1,82 @@
> [...]
> +#     # This will relax the dependency restrictions
> +#     # e.g.: abc>1,<=2 -> abc
> +#     relaxPythonDeps = [ "abc" ];
> +#     # This will relax all dependencies restrictions instead
> +#     # relaxPythonDeps = true;
> +#     # This will remove the dependency
> +#     # e.g.: cde>1,<=2 -> <nothing>
> +#     removePythonDeps = [ "cde" ];

`wheelRemoveDeps`
