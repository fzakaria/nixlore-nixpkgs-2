From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupytext: fix build by adding missing markdown-it-py dep; python3 only
Date: Tue, 08 Dec 2020 16:13:25 +0000
Message-ID: <106311.rc538550318@nixpkgs.nixlore.dev>
In-Reply-To: <106311.patch.b2d64e2c2841@nixpkgs.nixlore.dev>
References: <106311@nixpkgs.nixlore.dev> <106311.patch.b2d64e2c2841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106311#discussion_r538550318
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "test_spec"
> +    "test_texmath"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Markdown parser done right";
> +    homepage = "https://markdown-it-py.readthedocs.io/en/latest";
> +    changelog = "https://github.com/executablebooks/markdown-it-py/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/executablebooks/markdown-it-py/blob/${src.rev}/CHANGELOG.md";
```
