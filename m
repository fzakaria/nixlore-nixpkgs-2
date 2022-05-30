From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Mon, 30 May 2022 16:13:00 +0000
Message-ID: <175349.rc884967461@nixpkgs.nixlore.dev>
In-Reply-To: <175349.rc884366658@nixpkgs.nixlore.dev>
References: <175349@nixpkgs.nixlore.dev> <175349.rc884366658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884967461
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-exclude/default.nix b/pkgs/development/python-modules/mkdocs-exclude/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mkdocs-exclude";
> +  version = "1.0.2";
> +
> +  # Repository has only 3 commits and no tags. Each of these commits has
> +  # version of 1.0.0, 1.0.1 and 1.0.2 in setup.py, though.

Same for me but if upstream does not tag the releases correct. Whatever you prefer.
