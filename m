From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.fasm: init at 0.0.2.post100
Date: Fri, 25 Aug 2023 09:29:27 +0000
Message-ID: <251333.rc1305426023@nixpkgs.nixlore.dev>
In-Reply-To: <251333.patch.d3839c9a2dd1@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev> <251333.patch.d3839c9a2dd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333#discussion_r1305426023
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fasm/default.nix b/pkgs/development/python-modules/fasm/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, buildPythonPackage, fetchPypi }:

One entry per line will make the diff easier to read in the future.

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
}:
```
