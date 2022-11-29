From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.modeled: fix build
Date: Tue, 29 Nov 2022 16:07:53 +0000
Message-ID: <203260.rc1034956878@nixpkgs.nixlore.dev>
In-Reply-To: <203260.patch.a21648af6677@nixpkgs.nixlore.dev>
References: <203260@nixpkgs.nixlore.dev> <203260.patch.a21648af6677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203260#discussion_r1034956878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modeled/default.nix b/pkgs/development/python-modules/modeled/default.nix
> @@ -7,6 +7,7 @@
>  , moretools
>  , path
>  , pytestCheckHook
> +, pythonRemoveDepsHook

```suggestion
, pythonRelaxDepsHook
```
