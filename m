From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various pypy3Packages fixes
Date: Sat, 08 Apr 2023 23:37:28 +0000
Message-ID: <225137.rc1161170414@nixpkgs.nixlore.dev>
In-Reply-To: <225137.rc1161170333@nixpkgs.nixlore.dev>
References: <225137@nixpkgs.nixlore.dev> <225137.rc1161170333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225137#discussion_r1161170414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
> @@ -13,6 +14,8 @@ buildPythonPackage rec {
>      hash = "sha256-o/UIXTfvfj4ATEup+bPkDFT/GQHNER8FFFrjE6fGfRs=";
>    };
>  
> +  doCheck = !isPyPy;

```suggestion
  # uses nosetests which is not available on pypy
  doCheck = !isPyPy;
```
