From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx-fortran: init at unstable-2022-03-02
Date: Tue, 09 Aug 2022 19:40:06 +0000
Message-ID: <181271.rc941734571@nixpkgs.nixlore.dev>
In-Reply-To: <181271.rc939716087@nixpkgs.nixlore.dev>
References: <181271@nixpkgs.nixlore.dev> <181271.rc939716087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181271#discussion_r941734571
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-fortran/default.nix b/pkgs/development/python-modules/sphinx-fortran/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "sphinxfortran" ];
> +
> +  # Tests are failing because reference files are not updated
> +  # checkInputs = [
> +  #   pytestCheckHook
> +  # ];

Tests are failing because the references files have not been updated after the last three commits. I created a PR to update them.
