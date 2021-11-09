From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymarshal: init at 2.2.0
Date: Tue, 09 Nov 2021 03:43:25 +0000
Message-ID: <145155.rc745266290@nixpkgs.nixlore.dev>
In-Reply-To: <145155.patch.d066d3c2a7d4@nixpkgs.nixlore.dev>
References: <145155@nixpkgs.nixlore.dev> <145155.patch.d066d3c2a7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145155#discussion_r745266290
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymarshal/default.nix b/pkgs/development/python-modules/pymarshal/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, pyyaml
> +, setuptools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pymarshal";
> +  version = "2.2.0";
> +  format = "setuptools";

default
```suggestion
```
