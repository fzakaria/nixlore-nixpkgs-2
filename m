From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.gudhi: init + several dependencies
Date: Wed, 11 Aug 2021 21:50:07 +0000
Message-ID: <133539.rc687217741@nixpkgs.nixlore.dev>
In-Reply-To: <133539.patch.8c01dd2ca07c@nixpkgs.nixlore.dev>
References: <133539@nixpkgs.nixlore.dev> <133539.patch.8c01dd2ca07c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133539#discussion_r687217741
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymanopt/default.nix b/pkgs/development/python-modules/pymanopt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pymanopt";
> +  version = "0.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "refs/tags/${version}";

This should work:

```suggestion
    rev = version;
```
