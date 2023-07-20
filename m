From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Thu, 20 Jul 2023 19:39:35 +0000
Message-ID: <243459.rc1269890414@nixpkgs.nixlore.dev>
In-Reply-To: <243459.patch.d8e740ab9ebb@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.patch.d8e740ab9ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1269890414
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "tests/test_lru_cache.py"
> +    "tests/test_parsers.py"
> +    "tests/test_retry.py"
> +    "tests/test_utils.py"
> +  ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/alisaifee/coredis/blob/${version}/HISTORY.rst";

```suggestion
    changelog = "https://github.com/alisaifee/coredis/blob/${src.rev}/HISTORY.rst";
```
