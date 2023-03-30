From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add support for GameMode
Date: Thu, 30 Mar 2023 14:24:39 +0000
Message-ID: <223908.rc1153346273@nixpkgs.nixlore.dev>
In-Reply-To: <223908.patch.86361b5767e6@nixpkgs.nixlore.dev>
References: <223908@nixpkgs.nixlore.dev> <223908.patch.86361b5767e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223908#discussion_r1153346273
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -19,6 +19,7 @@
>  , extra-cmake-modules
>  , tomlplusplus
>  , ghc_filesystem
> +, gamemode

```suggestion
, gamemode
, enableGamemode ? true
```
