From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyTelegramBotAPI: fix build
Date: Sun, 27 Nov 2022 16:22:00 +0000
Message-ID: <203284.rc1032958150@nixpkgs.nixlore.dev>
In-Reply-To: <203284.patch.e4a3681a21cc@nixpkgs.nixlore.dev>
References: <203284@nixpkgs.nixlore.dev> <203284.patch.e4a3681a21cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203284#discussion_r1032958150
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
> @@ -21,6 +22,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      aiohttp
>      requests
> +    python310Packages.fastapi

```suggestion
    fastapi
```
