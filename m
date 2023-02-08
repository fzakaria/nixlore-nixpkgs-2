From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Wed, 08 Feb 2023 02:07:15 +0000
Message-ID: <215228.rc1099562436@nixpkgs.nixlore.dev>
In-Reply-To: <215228.patch.7e169967e571@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev> <215228.patch.7e169967e571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228#discussion_r1099562436
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  propagatedBuildInputs = [ sqlcipher ];
> +
> +  doCheck = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-+wa7UzaCWvIE6Obb/Ihema8UnFPr2P+HeDe1R4+iU+U=";
> +  };

No tests in the pypy sdist archive. Also move `src` after `format`.
