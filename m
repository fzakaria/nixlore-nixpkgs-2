From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Fri, 19 Feb 2021 08:49:54 +0000
Message-ID: <109841.rc579020336@nixpkgs.nixlore.dev>
In-Reply-To: <109841.patch.64cfeeffd04e@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev> <109841.patch.64cfeeffd04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#discussion_r579020336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xmlsec/default.nix b/pkgs/development/python-modules/xmlsec/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [
> +    pkgs.pkg-config pkgconfig setuptools_scm toml
> +  ];
> +  propagatedBuildInputs = [ lxml ];
> +
> +  # Full git clone required for test_doc_examples
> +  checkInputs = [ pytestCheckHook hypothesis ];
> +  pytestFlagsArray = [ "tests/" "--ignore=tests/test_doc_examples.py" ];

```suggestion
  pytestFlagsArray = [ "--ignore=tests/test_doc_examples.py" ];
```

set automatically
