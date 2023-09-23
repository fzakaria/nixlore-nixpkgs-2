From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Sat, 23 Sep 2023 11:13:24 +0000
Message-ID: <255937.rc1334969307@nixpkgs.nixlore.dev>
In-Reply-To: <255937.patch.feab5ab43a0f@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.patch.feab5ab43a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1334969307
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-runtime.nix b/pkgs/development/python-modules/python-fluent/fluent-runtime.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "fluent.syntax"
> +    "attrs"
> +    "babel"
> +    "pytz"
> +  ];

The import check should test if the import of the module works.

```suggestion
  pythonImportsCheck = [
    "fluent.runtime"
  ];
```
