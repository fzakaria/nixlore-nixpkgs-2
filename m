From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] streamdeck-ui: 2.0.6 -> 3.0.1
Date: Thu, 07 Sep 2023 01:36:03 +0000
Message-ID: <247618.rc1317989768@nixpkgs.nixlore.dev>
In-Reply-To: <247618.patch.041e8955d707@nixpkgs.nixlore.dev>
References: <247618@nixpkgs.nixlore.dev> <247618.patch.041e8955d707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247618#discussion_r1317989768
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
> @@ -34,9 +33,12 @@ stdenv.mkDerivation rec {
>      moveBuildTree
>    ];
>  
> -  buildInputs = with qt6; [
> +  buildInputs = with python.pkgs.qt6; [
>      # required
>      qtbase
> +    python.pkgs.ninja-python

```suggestion
    python.pkgs.ninja
```
