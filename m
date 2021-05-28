From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uproot: init at 4.0.8
Date: Fri, 28 May 2021 20:17:38 +0000
Message-ID: <124557.rc641795885@nixpkgs.nixlore.dev>
In-Reply-To: <124557.patch.9d84a8463953@nixpkgs.nixlore.dev>
References: <124557@nixpkgs.nixlore.dev> <124557.patch.9d84a8463953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124557#discussion_r641795885
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-hep-testdata/default.nix b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-9Y81BlIe00tF4b71jYHX4aGp3T58DrwfaKIlaprs9ME=n";
> +
> +    # for setuptools-scm
> +    # https://github.com/scikit-hep/scikit-hep-testdata/issues/59
> +    leaveDotGit = true;
> +  };
> +

```suggestion
  };

  SETUPTOOLS_SCM_PRETEND_VERSION = version;
```
