From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 07 Sep 2023 02:46:16 +0000
Message-ID: <253711.rc1318025389@nixpkgs.nixlore.dev>
In-Reply-To: <253711.r1614497474@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.r1614497474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1318025389
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed_zstd/default.nix b/pkgs/development/python-modules/indexed_zstd/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildPythonPackage

There's a name space collision with zstd
```suggestion
, buildPythonPackage
, pkgs
```
