From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python39Packages.mock:_remove_no_longer_require?= =?utf-8?q?d_dependencies,_enable=E2=80=A6?=
Date: Wed, 30 Mar 2022 12:27:05 +0000
Message-ID: <166324.rc838481464@nixpkgs.nixlore.dev>
In-Reply-To: <166324.patch.e823683f731b@nixpkgs.nixlore.dev>
References: <166324@nixpkgs.nixlore.dev> <166324.patch.e823683f731b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166324#discussion_r838481464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mock/default.nix b/pkgs/development/python-modules/mock/default.nix
> @@ -1,31 +1,29 @@
> [...]
>  , buildPythonPackage
>  , fetchPypi
> -, isPy27
> -, funcsigs
> -, six
> -, pbr
> +, fetchpatch
>  , python

```suggestion
, python
, pythonOlder
```
