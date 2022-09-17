From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:48:35 +0000
Message-ID: <191532.rc973611384@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.c9185dbf9189@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.c9185dbf9189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973611384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/recipe-scrapers/default.nix b/pkgs/development/python-modules/recipe-scrapers/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    requests
> +  ];
> +
> +  doCheck = true;
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest

```suggestion

  checkInputs = [
    pytestCheckHook
```
doCheck defaults to true and pytestCheckHook brings pytest in.
