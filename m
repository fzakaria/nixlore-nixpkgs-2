From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 13.0 -> 13.3
Date: Sat, 06 Mar 2021 23:08:53 +0000
Message-ID: <115287.rc588943217@nixpkgs.nixlore.dev>
In-Reply-To: <115287.rc588931698@nixpkgs.nixlore.dev>
References: <115287@nixpkgs.nixlore.dev> <115287.rc588931698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115287#discussion_r588943217
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
> @@ -7,21 +7,22 @@
> [...]
>  , isPy3k
>  }:
>  
>  buildPythonPackage rec {
>    pname = "python-telegram-bot";
> -  version = "13.0";
> +  version = "13.3";
>    disabled = !isPy3k;

We don't ship python 3 older than 3.6
