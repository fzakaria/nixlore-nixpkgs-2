From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.poetry: 1.2.2 -> 1.3.0
Date: Sat, 10 Dec 2022 04:18:00 +0000
Message-ID: <205370.rc1044977231@nixpkgs.nixlore.dev>
In-Reply-To: <205370.patch.49a487d96847@nixpkgs.nixlore.dev>
References: <205370@nixpkgs.nixlore.dev> <205370.patch.49a487d96847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205370#discussion_r1044977231
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -82,6 +78,7 @@ buildPythonPackage rec {
>      requests-toolbelt
>      shellingham
>      tomlkit
> +    trove-classifiers

From https://github.com/python-poetry/poetry/commit/b28339d8b76500025fadcd23c87debfc368b609c, I think tomli is needed in Python < 3.11.
