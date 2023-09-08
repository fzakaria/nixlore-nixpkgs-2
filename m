From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.natasha: init at 1.6.0
Date: Fri, 08 Sep 2023 04:13:34 +0000
Message-ID: <253417.rc1319333546@nixpkgs.nixlore.dev>
In-Reply-To: <253417.patch.b87ea3b156c3@nixpkgs.nixlore.dev>
References: <253417@nixpkgs.nixlore.dev> <253417.patch.b87ea3b156c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253417#discussion_r1319333546
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/natasha/default.nix b/pkgs/development/python-modules/natasha/default.nix
> @@ -0,0 +1,32 @@
> +{ buildPythonPackage, fetchPypi, python, pymorphy2, razdel, navec, slovnet
> +, yagry, ipymarkup, pytest, isPy3k, lib }:

```suggestion
{ lib
, buildPythonPackage
, ... 
}:
```
Would you please add a line per item for future diff?
