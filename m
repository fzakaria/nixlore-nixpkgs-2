From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.pygobject-stubs: init at 2.8.0
Date: Thu, 17 Aug 2023 07:01:20 +0000
Message-ID: <249663.rc1296760766@nixpkgs.nixlore.dev>
In-Reply-To: <249663.patch.8b84d90d84c6@nixpkgs.nixlore.dev>
References: <249663@nixpkgs.nixlore.dev> <249663.patch.8b84d90d84c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249663#discussion_r1296760766
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    ];
> +  };
> +
> +  meta = with lib; {
> +    description = "PEP 561 Typing Stubs for PyGObject";
> +    homepage = "https://github.com/pygobject/pygobject-stubs";
> +    changelog = "https://github.com/pygobject/pygobject-stubs/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.lgpl21Only;

```suggestion
    license = licenses.lgpl21Plus;
```

See https://github.com/pygobject/pygobject-stubs/blob/master/pyproject.toml#L20
