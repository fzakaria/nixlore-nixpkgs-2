From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.python-telegram-bot: 13.15 -> 20.0
Date: Sat, 14 Jan 2023 16:15:02 +0000
Message-ID: <209935.rc1070319354@nixpkgs.nixlore.dev>
In-Reply-To: <209935.rc1065935394@nixpkgs.nixlore.dev>
References: <209935@nixpkgs.nixlore.dev> <209935.rc1065935394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209935#discussion_r1070319354
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
> @@ -1,60 +1,124 @@
> [...]
> -  doCheck = false;
> -
>    pythonImportsCheck = [
>      "telegram"
>    ];
>  
> +  disabledTests = [
> +    # Tests require network access

I will work on that later.
