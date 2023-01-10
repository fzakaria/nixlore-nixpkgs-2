From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.python-telegram-bot: 13.15 -> 20.0
Date: Tue, 10 Jan 2023 15:37:13 +0000
Message-ID: <209935.rc1065935394@nixpkgs.nixlore.dev>
In-Reply-To: <209935.patch.bedece9c7dcc@nixpkgs.nixlore.dev>
References: <209935@nixpkgs.nixlore.dev> <209935.patch.bedece9c7dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209935#discussion_r1065935394
X-GitHub-Login: SuperSandro2000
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

Are those all tests? Maybe use paths to group them a bit.
