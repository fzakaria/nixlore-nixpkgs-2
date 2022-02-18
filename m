From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.aesara: init at 2.4.0
Date: Fri, 18 Feb 2022 19:30:13 +0000
Message-ID: <160155.rc810285597@nixpkgs.nixlore.dev>
In-Reply-To: <160155.patch.798468570779@nixpkgs.nixlore.dev>
References: <160155@nixpkgs.nixlore.dev> <160155.patch.798468570779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160155#discussion_r810285597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logical-unification/default.nix b/pkgs/development/python-modules/logical-unification/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    pytest-html
> +    pytest-benchmark
> +  ];
> +
> +  checkPhase = ''
> +    make lint
> +    make test
> +    make benchmark

benchmarking takes time and resources and is not useful for most packages.

```suggestion
```
