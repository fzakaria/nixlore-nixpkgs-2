From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Mon, 15 Mar 2021 01:08:50 +0000
Message-ID: <116367.rc593994894@nixpkgs.nixlore.dev>
In-Reply-To: <116367.patch.b92a2bca03ba@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.patch.b92a2bca03ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r593994894
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # sets from building on Hydra.
> +  removeDistribute = alias: with lib;
> +    if isDerivation alias then
> +      dontDistribute alias
> +    else alias;
> +
> +  # Make sure that we are not shadowing something from
> +  # all-packages.nix.

```suggestion
  # python-packages.nix.
```
