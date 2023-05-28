From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.oca-port: init at 0.13
Date: Sun, 28 May 2023 17:58:12 +0000
Message-ID: <224626.rc1208614054@nixpkgs.nixlore.dev>
In-Reply-To: <224626.patch.954953d2f447@nixpkgs.nixlore.dev>
References: <224626@nixpkgs.nixlore.dev> <224626.patch.954953d2f447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224626#discussion_r1208614054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oca-port/default.nix b/pkgs/development/python-modules/oca-port/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    requests
> +  ];
> +  format = "pyproject";
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  pythonImportsCheck = [ moduleName ];

```suggestion
  pythonImportsCheck = [ "oca_port" ];
```
