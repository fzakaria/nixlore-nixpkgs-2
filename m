From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maestral: enable darwin support
Date: Wed, 24 Jan 2024 17:55:12 +0000
Message-ID: <235871.rc1465343431@nixpkgs.nixlore.dev>
In-Reply-To: <235871.patch.600219a3db94@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev> <235871.patch.600219a3db94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871#discussion_r1465343431
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rubicon-objc/default.nix b/pkgs/development/python-modules/rubicon-objc/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, setuptools-scm
> +, unittestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rubicon-objc";
> +  version = "0.4.6";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
