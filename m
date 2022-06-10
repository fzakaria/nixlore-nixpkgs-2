From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.myst-parser: init at 0.18.0
Date: Fri, 10 Jun 2022 08:39:37 +0000
Message-ID: <177029.rc894295149@nixpkgs.nixlore.dev>
In-Reply-To: <177029.patch.7da38d0f4a2b@nixpkgs.nixlore.dev>
References: <177029@nixpkgs.nixlore.dev> <177029.patch.7da38d0f4a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177029#discussion_r894295149
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  #   pytest-regressions
> +  #   sphinx-pytest
> +  #   pytestCheckHook
> +  # ];
> +
> +  meta = with lib; {
> +    description = "Sphinx and Docutils extension to parse MyST";
> +    homepage = "https://piccolo-theme.readthedocs.io";

Stale entry.

```suggestion
    homepage = "https://myst-parser.readthedocs.io/";
```
