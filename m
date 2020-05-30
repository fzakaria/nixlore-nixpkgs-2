From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Sat, 30 May 2020 20:18:19 +0000
Message-ID: <89213.rc432884184@nixpkgs.nixlore.dev>
In-Reply-To: <89213.patch.32da240a9991@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev> <89213.patch.32da240a9991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#discussion_r432884184
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/memoized-property/default.nix b/pkgs/development/python-modules/memoized-property/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  checkInputs = [ ];
> +  propagatedBuildInputs = [ ];
> +
> +  checkPhase = ''
> +      ${python.interpreter} -c 'import memoized_property'
> +  '';
> +

use pythonImportsCheck
