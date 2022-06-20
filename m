From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlpath: init at 3.6.3
Date: Mon, 20 Jun 2022 13:24:46 +0000
Message-ID: <147378.rc901659339@nixpkgs.nixlore.dev>
In-Reply-To: <147378.r1012267268@nixpkgs.nixlore.dev>
References: <147378@nixpkgs.nixlore.dev> <147378.r1012267268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147378#discussion_r901659339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlpath/default.nix b/pkgs/development/python-modules/yamlpath/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "wwkimball";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "4lLKMMsjVWbnfiaOzdBePOtOwPN8nui3Ux6e55YdGoo=";
> +  };
> +
> +  propagatedBuildInputs = [ pinned-ruamel-yaml ];
> +  checkInputs = [ hiera-eyaml mock pytest-console-scripts pytest-cov pytestCheckHook ];

```suggestion
  checkInputs = [ hiera-eyaml mock pytest-console-scripts pytestCheckHook ];
```
We don't care about coverage
