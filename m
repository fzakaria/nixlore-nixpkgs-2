From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.embrace: init at 4.0.0
Date: Wed, 04 Aug 2021 15:00:19 +0000
Message-ID: <131425.rc682700418@nixpkgs.nixlore.dev>
In-Reply-To: <131425.patch.a76ce66131b0@nixpkgs.nixlore.dev>
References: <131425@nixpkgs.nixlore.dev> <131425.patch.a76ce66131b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131425#discussion_r682700418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/embrace/default.nix b/pkgs/development/python-modules/embrace/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "embrace-sql";
> +    rev = "v${version}-release";
> +    sha256 = "sha256-G/7FeKlMbOWobQOpD7/0JiTFpf8oWZ1TxPpDS9wrKMo=";
> +  };
> +
> +  propagatedBuildInputs = [ sqlparse wrapt ];
> +  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ pname ];

```suggestion
  pythonImportsCheck = [ "embrace" ];
```
