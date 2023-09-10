From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.natasha: init at 1.6.0
Date: Sun, 10 Sep 2023 08:54:48 +0000
Message-ID: <253417.rc1320725798@nixpkgs.nixlore.dev>
In-Reply-To: <253417.patch.b343fdee84ca@nixpkgs.nixlore.dev>
References: <253417@nixpkgs.nixlore.dev> <253417.patch.b343fdee84ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253417#discussion_r1320725798
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipymarkup/default.nix b/pkgs/development/python-modules/ipymarkup/default.nix
> @@ -0,0 +1,24 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, intervaltree
> +}: buildPythonPackage rec {

nit
```suggestion
}:

buildPythonPackage rec {
```
