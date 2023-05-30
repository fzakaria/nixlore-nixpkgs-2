From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python311Packages.dissect: 3.5 -> 3.6
Date: Tue, 30 May 2023 21:44:19 +0000
Message-ID: <234492.rc1210853266@nixpkgs.nixlore.dev>
In-Reply-To: <234492.rc1208219660@nixpkgs.nixlore.dev>
References: <234492@nixpkgs.nixlore.dev> <234492.rc1208219660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234492#discussion_r1210853266
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
> @@ -1,8 +1,8 @@
> -{ buildPythonPackage
> +{ lib
> +, buildPythonPackage
>  , cython

`lib` is located first for the vast majority of Python modules and the position where `nix-init` puts it.
