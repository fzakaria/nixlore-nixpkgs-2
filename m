From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinx-better-theme: init at 0.1.5
Date: Wed, 11 May 2022 21:01:50 +0000
Message-ID: <171595.rc870752002@nixpkgs.nixlore.dev>
In-Reply-To: <171595.patch.3636e3fabe5f@nixpkgs.nixlore.dev>
References: <171595@nixpkgs.nixlore.dev> <171595.patch.3636e3fabe5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171595#discussion_r870752002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-better-theme/default.nix b/pkgs/development/python-modules/sphinx-better-theme/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "irskep";
> +    repo = "sphinx-better-theme";
> +    rev = "v${version}";
> +    sha256 = "07lhfmsjcfzcchsjzh6kxdq5s47j2a6lb5wv3m1kmv2hcm3gvddh";
> +  };
> +  propagatedBuildInputs = [ ];
> +  nativeBuildInputs = [ sphinxHook ];
> +  pythonImportsCheck = [ "better" ];

```suggestion
  };

  nativeBuildInputs = [ sphinxHook ];

  pythonImportsCheck = [ "better" ];
```
