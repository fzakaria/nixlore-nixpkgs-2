From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sun, 09 Jan 2022 08:50:24 +0000
Message-ID: <124002.rc780751807@nixpkgs.nixlore.dev>
In-Reply-To: <124002.rc780751798@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev> <124002.rc780751798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002#discussion_r780751807
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bootstrapped-pytest/default.nix b/pkgs/development/python-modules/bootstrapped-pytest/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
> +
> +    echo "Building setuptools wheel..."
> +
> +    mkdir wheel
> +
> +    # install setuptools and setuptools-scm
> +    ${python}/bin/python -m pip wheel --wheel-dir wheel --no-build-isolation --no-index --no-dependencies --no-cache renamed/setuptools*

and on the following lines as well
