From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Sat, 30 May 2020 20:17:48 +0000
Message-ID: <89213.rc432884100@nixpkgs.nixlore.dev>
In-Reply-To: <89213.patch.f8291a2dd2fc@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev> <89213.patch.f8291a2dd2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#discussion_r432884100
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gffutils/default.nix b/pkgs/development/python-modules/gffutils/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  checkInputs = [ nose wget ];
> +  propagatedBuildInputs = [ pyfaidx six argh argcomplete simplejson ];
> +
> +  checkPhase = ''
> +    # sh gffutils/test/data/download-large-annotation-files.sh
> +    # nosetests

why no test suite?
```suggestion
    # nosetests
```
