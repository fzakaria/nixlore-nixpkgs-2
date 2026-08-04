From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] python310Packages.GitPython: 3.1.27 -> 3.1.29
Date: Tue, 04 Aug 2026 19:44:09 +0000
Message-ID: <198244.rc3715662074@nixpkgs.nixlore.dev>
In-Reply-To: <198244.patch.9b691fbedd3d@nixpkgs.nixlore.dev>
References: <198244@nixpkgs.nixlore.dev> <198244.patch.9b691fbedd3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198244#discussion_r3715662074
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gitpython/default.nix b/pkgs/development/python-modules/gitpython/default.nix
> @@ -1,44 +1,47 @@
> [...]
> -    })
> -  ];
> -
>    propagatedBuildInputs = [
> -    gitdb
>      ddt
> +    gitdb
> +    pkgs.gitMinimal

```suggestion
```
What do we have `postPatch` for?
