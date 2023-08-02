From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.jupyterlab: 3.6.3 -> 4.0.3
Date: Wed, 02 Aug 2023 17:02:39 +0000
Message-ID: <244209.rc1282193776@nixpkgs.nixlore.dev>
In-Reply-To: <244209.patch.690e58e11de6@nixpkgs.nixlore.dev>
References: <244209@nixpkgs.nixlore.dev> <244209.patch.690e58e11de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244209#discussion_r1282193776
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
> @@ -3,97 +3,66 @@
> [...]
>  
>    meta = {
> -    description = "The Jupyter HTML notebook is a web-based notebook environment for interactive computing";
> +    changelog = "https://github.com/jupyter/notebook/blob/v${version}/CHANGELOG.md";
> +    description = "Web-based notebook environment for interactive computing";
>      homepage = "https://github.com/jupyter/notebook";
>      license = lib.licenses.bsd3;
> -    maintainers = with lib.maintainers; [ fridh ];

@FRidh Would you like to be a member of `teams.jupyter`?
