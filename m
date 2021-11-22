From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add pythonPackages.csv-diff and dependencies
Date: Mon, 22 Nov 2021 13:52:57 +0000
Message-ID: <146990.rc754298821@nixpkgs.nixlore.dev>
In-Reply-To: <146990.rc754268612@nixpkgs.nixlore.dev>
References: <146990@nixpkgs.nixlore.dev> <146990.rc754268612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146990#discussion_r754298821
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictdiffer/default.nix b/pkgs/development/python-modules/dictdiffer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    pytest
> +    pytest-cov
> +    pytest-isort
> +    pytest-pycodestyle
> +    pytest-pydocstyle
> +    pytest-runner
> +    sphinx
> +    tox

So should I disable all tests then?
