From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 13.0 -> 13.3
Date: Sun, 07 Mar 2021 02:34:50 +0000
Message-ID: <115287.rc588961283@nixpkgs.nixlore.dev>
In-Reply-To: <115287.patch.5bc65364b9e1@nixpkgs.nixlore.dev>
References: <115287@nixpkgs.nixlore.dev> <115287.patch.5bc65364b9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115287#discussion_r588961283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
> @@ -7,25 +7,29 @@
> [...]
>  
>    checkInputs = [ pytest ];
> -  propagatedBuildInputs = [ certifi future urllib3 tornado decorator ];
> +  propagatedBuildInputs = [ certifi future urllib3 tornado decorator APScheduler ];
>  
>    # --with-upstream-urllib3 is not working properly
>    postPatch = ''
>      rm -rf telegram/vendor

```suggestion
    rm -r telegram/vendor
```
