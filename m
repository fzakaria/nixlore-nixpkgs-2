From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiogram: init at 2.25.1
Date: Sat, 22 Jul 2023 20:54:47 +0000
Message-ID: <244909.rc1271342063@nixpkgs.nixlore.dev>
In-Reply-To: <244909.patch.6baf91f97429@nixpkgs.nixlore.dev>
References: <244909@nixpkgs.nixlore.dev> <244909.patch.6baf91f97429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244909#discussion_r1271342063
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiogram/default.nix b/pkgs/development/python-modules/aiogram/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pytest-lazy-fixture
> +    pytestCheckHook
> +    redis
> +  ];
> +
> +  meta = with lib; {
> +    description = "Modern and fully asynchronous framework for Telegram Bot API";
> +    homepage = "https://github.com/aiogram/aiogram";

```suggestion
    homepage = "https://github.com/aiogram/aiogram";
    changelog = "https://github.com/aiogram/aiogram/releases/tag/v${version}";
```
