From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Fri, 08 Jul 2022 13:32:10 +0000
Message-ID: <177538.rc916820287@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.c5d7fc0b3cfa@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.c5d7fc0b3cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916820287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
> @@ -37,8 +42,9 @@ buildPythonPackage rec {
>    ];
>  
>    buildInputs = [
> -    glib
> +    # # .so files link to these

```suggestion
    # .so files link to these
```
