From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sphinx-intl init at 2.1.0 and transifex-cli: init at 1.6.7
Date: Sat, 08 Apr 2023 17:32:36 +0000
Message-ID: <225312.rc1161137985@nixpkgs.nixlore.dev>
In-Reply-To: <225312.patch.e9e20777cff7@nixpkgs.nixlore.dev>
References: <225312@nixpkgs.nixlore.dev> <225312.patch.e9e20777cff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225312#discussion_r1161137985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-intl/default.nix b/pkgs/development/python-modules/sphinx-intl/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    mock
> +  ];
> +
> +  pythonImportsCheck = [ "sphinx_intl" ];
> +
> +  preCheck = ''
> +    export PATH=${lib.getBin transifex-cli}/bin:$PATH
> +  '';

```suggestion
```
