From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 22.8.0 -> 22.10.0
Date: Tue, 25 Oct 2022 14:29:36 +0000
Message-ID: <194899.rc1004566752@nixpkgs.nixlore.dev>
In-Reply-To: <194899.patch.2bbee7441831@nixpkgs.nixlore.dev>
References: <194899@nixpkgs.nixlore.dev> <194899.patch.2bbee7441831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194899#discussion_r1004566752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -21,16 +24,22 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ setuptools-scm ];
> +  nativeBuildInputs = [
> +    hatch-fancy-pypi-readme
> +    hatch-vcs
> +    hatchling
> +    setuptools-scm

```suggestion
```
that is already a dependency of hatch-vcs
