From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Sun, 15 May 2022 12:24:36 +0000
Message-ID: <173141.rc873161526@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.99601311778a@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.99601311778a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r873161526
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyschemes/default.nix b/pkgs/development/python-modules/pyschemes/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pytestCheckHook
> +
> +
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyschemes";
> +  version = "ca6483d13159ba65ba6fc2f77b90421c40f2bbf2";

```suggestion
  version = "unstable-YYYY-MM-DD";
```
Why not use 1.0.0? https://pypi.org/project/pyschemes/#history
