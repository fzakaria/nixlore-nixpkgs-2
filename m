From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.speechbrain: init at 0.5.14
Date: Sun, 16 Jul 2023 13:41:06 +0000
Message-ID: <243290.rc1264687013@nixpkgs.nixlore.dev>
In-Reply-To: <243290.rc1263048791@nixpkgs.nixlore.dev>
References: <243290@nixpkgs.nixlore.dev> <243290.rc1263048791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243290#discussion_r1264687013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, torchaudio
> +, tqdm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "speechbrain";
> +  version = "0.5.14";
> +

> Since this repo has a `pyproject.toml` file, can we add:

That's not the deciding factor. The project needs to use that file to build the package which it doesn't https://github.com/speechbrain/speechbrain/blob/develop/pyproject.toml

The format of the package is setuptools because that is used to build the package https://github.com/speechbrain/speechbrain/blob/develop/setup.py
