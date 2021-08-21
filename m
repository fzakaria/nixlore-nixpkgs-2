From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdtoolkit: init at 3.2.8
Date: Sat, 21 Aug 2021 09:40:27 +0000
Message-ID: <132174.rc693332132@nixpkgs.nixlore.dev>
In-Reply-To: <132174.patch.d9aff0adcd00@nixpkgs.nixlore.dev>
References: <132174@nixpkgs.nixlore.dev> <132174.patch.d9aff0adcd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132174#discussion_r693332132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gdtoolkit/default.nix b/pkgs/development/tools/gdtoolkit/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3+zr1JcCt8HPwDG0j+ttnzGOhvUmaz+qzbE2wGyT86M=";
> +  };
> +
> +  propagatedBuildInputs = [ lark-parser080 docopt pyyaml setuptools ];
> +
> +  doCheck = false;

Please comment why tests are disabled? Can we add a pythonImportsCheck instead?
