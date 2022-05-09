From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.httpie-ntlm: init at 1.0.2
Date: Mon, 09 May 2022 09:41:41 +0000
Message-ID: <169302.rc867828473@nixpkgs.nixlore.dev>
In-Reply-To: <169302.patch.8f9fd7c7757c@nixpkgs.nixlore.dev>
References: <169302@nixpkgs.nixlore.dev> <169302.patch.8f9fd7c7757c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169302#discussion_r867828473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpie-ntlm/default.nix b/pkgs/development/python-modules/httpie-ntlm/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, pythonAtLeast
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "httpie-ntlm";
> +  version = "1.0.2";
> +  format = "setuptools";
> +  disabled = pythonAtLeast "3.10";

```suggestion
```
Why shouldn't it work with python 3.11? if we use httpie from the same pythonPackages it will always have the same python version.
