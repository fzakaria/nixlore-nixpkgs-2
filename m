From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.sphinx-book-theme: Mark as broken
Date: Sat, 20 Aug 2022 23:31:53 +0000
Message-ID: <187401.rc950760650@nixpkgs.nixlore.dev>
In-Reply-To: <187401.patch.34b445ad3099@nixpkgs.nixlore.dev>
References: <187401@nixpkgs.nixlore.dev> <187401.patch.34b445ad3099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187401#discussion_r950760650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-book-theme/default.nix b/pkgs/development/python-modules/sphinx-book-theme/default.nix
> @@ -36,5 +39,8 @@ buildPythonPackage rec {
>      homepage = "https://github.com/executablebooks/sphinx-book-theme";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ marsam ];
> +    # Missing sphinx 5.X support
> +    # https://github.com/executablebooks/sphinx-book-theme/issues/592
> +    broken = true;

If this wouldn't be a wheel I would suggest to patch the source instead.
