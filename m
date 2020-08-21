From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.aioitertools: init at 0.7.0
Date: Fri, 21 Aug 2020 13:25:52 +0000
Message-ID: <95828.rc474694675@nixpkgs.nixlore.dev>
In-Reply-To: <95828.patch.3f5fe0c8733f@nixpkgs.nixlore.dev>
References: <95828@nixpkgs.nixlore.dev> <95828.patch.3f5fe0c8733f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95828#discussion_r474694675
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioitertools/default.nix b/pkgs/development/python-modules/aioitertools/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchPypi
> +, typing-extensions
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aioitertools";
> +  version = "0.7.0";

```suggestion
  version = "0.7.0";
  disabled = pythonOlder "3.6";
```

```
https://github.com/NixOS/nixpkgs/pull/95828
1 package failed to build:
python27Packages.aioitertools

2 packages built:
python37Packages.aioitertools python38Packages.aioitertools
```
