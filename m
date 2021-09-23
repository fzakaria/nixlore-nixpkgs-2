From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cvehound: init at 1.0.4
Date: Thu, 23 Sep 2021 12:43:14 +0000
Message-ID: <139147.rc714757383@nixpkgs.nixlore.dev>
In-Reply-To: <139147.rc714740571@nixpkgs.nixlore.dev>
References: <139147@nixpkgs.nixlore.dev> <139147.rc714740571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139147#discussion_r714757383
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cvehound/default.nix b/pkgs/development/tools/analysis/cvehound/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    psutil
> +    setuptools
> +    sympy
> +  ];
> +
> +  checkInputs = [
> +    GitPython
> +    pytest

The tests try to clone the kernel sources, so I kept `checkInputs` but added `doCheck = false`.
