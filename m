From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beancount-black: init at 0.1.13
Date: Mon, 18 Apr 2022 14:40:45 +0000
Message-ID: <169195.rc852164024@nixpkgs.nixlore.dev>
In-Reply-To: <169195.patch.fb4c418816ae@nixpkgs.nixlore.dev>
References: <169195@nixpkgs.nixlore.dev> <169195.patch.fb4c418816ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169195#discussion_r852164024
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount-parser/default.nix b/pkgs/development/python-modules/beancount-parser/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Standalone Lark based Beancount syntax parser";
> +    homepage = "https://github.com/LaunchPlatform/beancount-parser/";
> +    license = with licenses; [ mit ];
> +    platforms = platforms.all;

This is usually the default.

```suggestion
```
