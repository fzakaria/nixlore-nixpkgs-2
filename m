From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Sat, 30 May 2020 20:19:04 +0000
Message-ID: <89213.rc432884279@nixpkgs.nixlore.dev>
In-Reply-To: <89213.patch.32da240a9991@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev> <89213.patch.32da240a9991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#discussion_r432884279
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-plot/default.nix b/pkgs/development/python-modules/scikit-plot/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "scikit-plot";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "2c7948817fd2dc06879cfe3c1fdde56a8e71fa5ac626ffbe79f043650baa6242";
> +  };
> +
> +  buildInputs = [  ];

```suggestion
```
