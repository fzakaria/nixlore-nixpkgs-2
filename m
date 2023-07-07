From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pystardict: init at 0.8
Date: Fri, 07 Jul 2023 11:25:18 +0000
Message-ID: <241711.rc1255678785@nixpkgs.nixlore.dev>
In-Reply-To: <241711.patch.4e68e8af0867@nixpkgs.nixlore.dev>
References: <241711@nixpkgs.nixlore.dev> <241711.patch.4e68e8af0867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241711#discussion_r1255678785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystardict/default.nix b/pkgs/development/python-modules/pystardict/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pystardict";
> +  version = "0.8";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "lig";
> +    repo = pname;

```suggestion
    repo = "pystardict";
```
