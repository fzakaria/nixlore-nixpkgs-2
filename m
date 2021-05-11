From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastapi: fix build
Date: Tue, 11 May 2021 16:10:41 +0000
Message-ID: <122457.rc630326343@nixpkgs.nixlore.dev>
In-Reply-To: <122457.patch.3681cf7d1282@nixpkgs.nixlore.dev>
References: <122457@nixpkgs.nixlore.dev> <122457.patch.3681cf7d1282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122457#discussion_r630326343
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-logging/default.nix b/pkgs/development/python-modules/json-logging/default.nix
> @@ -1,5 +1,6 @@
>  { lib
>  , buildPythonPackage
> +, pythonAtLeast

```suggestion
```
