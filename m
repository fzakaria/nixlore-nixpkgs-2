From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New python packages
Date: Tue, 10 Aug 2021 14:11:10 +0000
Message-ID: <133075.rc686058429@nixpkgs.nixlore.dev>
In-Reply-To: <133075.rc684705814@nixpkgs.nixlore.dev>
References: <133075@nixpkgs.nixlore.dev> <133075.rc684705814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133075#discussion_r686058429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictdiffer/default.nix b/pkgs/development/python-modules/dictdiffer/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, pycodestyle
> +, pydocstyle
> +, pytest
> +, pytest-cov
> +, pytest-pycodestyle
> +, pytest-pydocstyle
> +, pytest-isort
> +, pytest-runner

Yes, pytest-runner does not fully work in nixpkgs anyway and we normally patch the requirement on it out together with pytest-cov.
