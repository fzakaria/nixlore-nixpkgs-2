From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyvis: init at 2021-04-29
Date: Thu, 24 Jun 2021 08:46:07 +0000
Message-ID: <127811.rc657752151@nixpkgs.nixlore.dev>
In-Reply-To: <127811.patch.d544b7bc8692@nixpkgs.nixlore.dev>
References: <127811@nixpkgs.nixlore.dev> <127811.patch.d544b7bc8692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127811#discussion_r657752151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvis/default.nix b/pkgs/development/python-modules/pyvis/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, jsonpickle
> +, numpy }:
> +
> +buildPythonPackage rec {
> +  pname = "pyvis";
> +  version = "unstable-2021-04-29";
> +
> +  disabled = !isPy3k;

```suggestion
```
no longer required since the package split of python2 and python3.
