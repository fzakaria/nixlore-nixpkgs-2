From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] python3Packages.nixpkgs: unmark as broken
Date: Sun, 08 Nov 2020 18:13:19 +0000
Message-ID: <103151.rc519458804@nixpkgs.nixlore.dev>
In-Reply-To: <103151.patch.4867cf7f497b@nixpkgs.nixlore.dev>
References: <103151@nixpkgs.nixlore.dev> <103151.patch.4867cf7f497b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103151#discussion_r519458804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs/default.nix b/pkgs/development/python-modules/nixpkgs/default.nix
> @@ -24,7 +24,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/t184256/nixpkgs-python-importer";
>      license = licenses.mit;
>      maintainers = with maintainers; [ t184256 ];
> -    broken = true;
>    };

```suggestion
```
