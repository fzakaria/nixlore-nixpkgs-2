From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Thu, 19 May 2022 17:01:40 +0000
Message-ID: <173141.rc877306694@nixpkgs.nixlore.dev>
In-Reply-To: <173141.patch.99601311778a@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.patch.99601311778a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r877306694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyschemes/default.nix b/pkgs/development/python-modules/pyschemes/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  # tests
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyschemes";
> +  version = "unstable-2017-11-08";
> +  format = "setuptools";

```suggestion
  format = "setuptools";
  
  disabled = pythonAtLeast "3.10";
```
