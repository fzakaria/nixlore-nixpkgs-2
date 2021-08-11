From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdtoolkit: init at 3.2.8
Date: Wed, 11 Aug 2021 23:44:20 +0000
Message-ID: <132174.rc687266390@nixpkgs.nixlore.dev>
In-Reply-To: <132174.patch.d9aff0adcd00@nixpkgs.nixlore.dev>
References: <132174@nixpkgs.nixlore.dev> <132174.patch.d9aff0adcd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132174#discussion_r687266390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gdtoolkit/default.nix b/pkgs/development/tools/gdtoolkit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3+zr1JcCt8HPwDG0j+ttnzGOhvUmaz+qzbE2wGyT86M=";
> +  };
> +
> +  buildInputs = [ lark-parser docopt pyyaml setuptools ];
> +  propagatedBuildInputs = [ lark-parser docopt pyyaml setuptools ];

```suggestion
  propagatedBuildInputs = [ lark-parser docopt pyyaml setuptools ];
```
