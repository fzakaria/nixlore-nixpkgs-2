From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-tado: init at 0.9.0
Date: Wed, 30 Dec 2020 11:56:54 +0000
Message-ID: <107956.rc550169357@nixpkgs.nixlore.dev>
In-Reply-To: <107956.patch.112dfd0e21d7@nixpkgs.nixlore.dev>
References: <107956@nixpkgs.nixlore.dev> <107956.patch.112dfd0e21d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107956#discussion_r550169357
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +  checkInputs = [ pytestCheckHook ];
> +
> +  meta = with lib; {
> +    description =
> +      "PyTado from chrism0dwk, modfied by w.malgadey, diplix, michaelarnauts, LenhartStephan, splifter, syssi, andersonshatch, Yippy, p0thi";

The description on PyPI is useless. This one from GitHub is better:

```suggestion
      "Python binding for Tado web API. Pythonize your central heating!";
```
