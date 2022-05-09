From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Mon, 09 May 2022 12:57:32 +0000
Message-ID: <163964.rc867983155@nixpkgs.nixlore.dev>
In-Reply-To: <163964.patch.7b560da1dc98@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.patch.7b560da1dc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r867983155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/strictdoc/default.nix b/pkgs/applications/science/engineering/strictdoc/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    guzzle_sphinx_theme
> +    html5lib
> +    invoke
> +    mypy
> +    openpyxl
> +    poetry-core
> +    pylint
> +    pytest

```suggestion
    pytestCheckHook
```
and goes into checkInputs.
