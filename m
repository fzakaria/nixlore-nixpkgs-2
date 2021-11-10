From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.jedi-lanugage-server: init at 0.34.8
Date: Wed, 10 Nov 2021 15:52:30 +0000
Message-ID: <145372.rc746727894@nixpkgs.nixlore.dev>
In-Reply-To: <145372.patch.0a79063bacd1@nixpkgs.nixlore.dev>
References: <145372@nixpkgs.nixlore.dev> <145372.patch.0a79063bacd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145372#discussion_r746727894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docstring-to-markdown/default.nix b/pkgs/development/python-modules/docstring-to-markdown/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-XVTlSqqWmvnB5nvjvgGDJmg71KKTq2hHB4//QW7ugvA=";
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-cov
> +    pytest-flake8
> +    mypy

```suggestion
```

There is no advantage of running those. Please patch out the requirement.
