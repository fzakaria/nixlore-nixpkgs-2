From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Sat, 23 Sep 2023 22:16:41 +0000
Message-ID: <256009.rc1335073442@nixpkgs.nixlore.dev>
In-Reply-To: <256009.patch.8a918ddc4895@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.patch.8a918ddc4895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1335073442
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/controku/default.nix b/pkgs/development/python-modules/controku/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, python3Packages
> +, fetchFromGitHub
> +, setuptools
> +, requests
> +, ssdpy
> +}:

```suggestion
, appdirs 
, pygobject3
, gobject-introspection
, gtk3 
, wrapGAppsHook 
, buildApplication ? false
}:
```
