From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sat, 02 Dec 2023 22:07:27 +0000
Message-ID: <228099.rc1412885421@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.a65c860ec5df@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.a65c860ec5df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1412885421
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babelfont/default.nix b/pkgs/development/python-modules/babelfont/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "simoncozens";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-1DHcJDVaCgIAODyf5UUrXej8x3ySD4+6/KtxuF2yFV4=";
> +  };
> +
> +  format = "pyproject";

Nowadays people use `pyproject = true;` instead. See:

https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters
