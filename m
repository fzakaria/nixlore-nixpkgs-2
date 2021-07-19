From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pylsp-mypy: init at 0.5.1
Date: Mon, 19 Jul 2021 17:18:17 +0000
Message-ID: <130642.rc672486286@nixpkgs.nixlore.dev>
In-Reply-To: <130642.patch.a6ad95bd1be2@nixpkgs.nixlore.dev>
References: <130642@nixpkgs.nixlore.dev> <130642.patch.a6ad95bd1be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130642#discussion_r672486286
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylsp-mypy/default.nix b/pkgs/development/python-modules/pylsp-mypy/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, python-lsp-server
> +, pythonAtLeast
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pylsp-mypy";
> +  version = "0.5.1";
> +  disabled = !(pythonAtLeast "3.6");

```suggestion
  disabled = pythonOlder "3.6";
```
