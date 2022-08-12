From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.future-stubs: init at 0.18.0.0
Date: Fri, 12 Aug 2022 22:36:47 +0000
Message-ID: <186135.rc944912545@nixpkgs.nixlore.dev>
In-Reply-To: <186135.patch.2a88a30a57fe@nixpkgs.nixlore.dev>
References: <186135@nixpkgs.nixlore.dev> <186135.patch.2a88a30a57fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186135#discussion_r944912545
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-stubs/default.nix b/pkgs/development/python-modules/future-stubs/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  propagatedBuildInputs = [ future ];
> +
> +  # As packaged in pypi, the future-stubs library had several minor but fatal
> +  # packaging problems. These patches fix the problems:
> +  # - setup.cfg references a LICENSE.txt file that doesn't exist.
> +  # - setup.py install_requires "python-future" instead of "future"
> +  # - The package is missing the `py.typed` files that mypy requires.

These can probably be fixed by checkout on the source repo https://github.com/PythonCharmers/python-future
