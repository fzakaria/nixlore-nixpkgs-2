From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinx-intl: init at 2.0.1
Date: Wed, 25 Nov 2020 01:11:44 +0000
Message-ID: <99544.rc530044208@nixpkgs.nixlore.dev>
In-Reply-To: <99544.patch.20d63ebea91e@nixpkgs.nixlore.dev>
References: <99544@nixpkgs.nixlore.dev> <99544.patch.20d63ebea91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99544#discussion_r530044208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-intl/default.nix b/pkgs/development/python-modules/sphinx-intl/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "2.0.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1d1q0sanjp4nkfvhsxi75zf3xjyyi8nzxvl3v7l0jy9ld70nwnmj";
> +  };
> +
> +  propagatedBuildInputs = [ Babel click sphinx ];

Please disable tests or fetch from GitHub where maybe tests are included:

```
writing manifest file 'sphinx_intl.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```
