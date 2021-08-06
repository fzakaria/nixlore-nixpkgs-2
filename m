From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ballerburg: init at 1.2.0
Date: Fri, 06 Aug 2021 08:36:20 +0000
Message-ID: <132824.rc684056706@nixpkgs.nixlore.dev>
In-Reply-To: <132824.patch.fe457d591d9b@nixpkgs.nixlore.dev>
References: <132824@nixpkgs.nixlore.dev> <132824.patch.fe457d591d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132824#discussion_r684056706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ballerburg/default.nix b/pkgs/games/ballerburg/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchurl, cmake, SDL, ... }:

```suggestion
{ lib, stdenv, fetchurl, cmake, SDL }:
```
