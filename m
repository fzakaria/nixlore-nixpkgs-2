From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mypy: 1.3.0 -> 1.4.1
Date: Thu, 20 Jul 2023 22:37:08 +0000
Message-ID: <244567.rc1270048991@nixpkgs.nixlore.dev>
In-Reply-To: <244567.patch.36947418902e@nixpkgs.nixlore.dev>
References: <244567@nixpkgs.nixlore.dev> <244567.patch.36947418902e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244567#discussion_r1270048991
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
> @@ -31,24 +31,23 @@
> [...]
>    };
>  
>    nativeBuildInputs = [
>      mypy-extensions
>      setuptools
>      types-psutil
>      types-setuptools
> -    types-typed-ast

I think this was a mistake. :smile:
