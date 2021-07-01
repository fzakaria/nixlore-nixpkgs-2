From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mip: init at 1.13.0
Date: Thu, 01 Jul 2021 16:20:38 +0000
Message-ID: <128896.rc662429509@nixpkgs.nixlore.dev>
In-Reply-To: <128896.patch.550444d9b4cc@nixpkgs.nixlore.dev>
References: <128896@nixpkgs.nixlore.dev> <128896.patch.550444d9b4cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128896#discussion_r662429509
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.13.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0ynczcabpxqwg797wscw1gck4wg574wc2zyp77qsas8jv7xb6b5j";
> +  };
> +
> +  buildInputs = [ setuptools_scm cffi ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];
  
  propagatedBuildInputs = [ cffi ];
```
