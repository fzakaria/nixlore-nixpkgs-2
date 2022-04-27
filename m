From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Wed, 27 Apr 2022 15:01:05 +0000
Message-ID: <170618.rc859911100@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.a12295c1f987@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.a12295c1f987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r859911100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstep-plist/default.nix b/pkgs/development/python-modules/openstep-plist/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    extension = "zip";
> +  };
> +
> +  nativeBuildInputs = [ setuptools_scm git cython];
> +  checkInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "A parser for the 'old style' OpenStep property list format (also known as ASCII plist), written in Cython. ";

```suggestion
    description = "Parser for the 'old style' OpenStep property list format also known as ASCII plist";
```
