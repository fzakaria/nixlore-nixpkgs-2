From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hhexen: init at 1.6.3
Date: Mon, 25 Jan 2021 20:29:49 +0000
Message-ID: <110792.rc564022335@nixpkgs.nixlore.dev>
In-Reply-To: <110792.patch.ff0595a9c527@nixpkgs.nixlore.dev>
References: <110792@nixpkgs.nixlore.dev> <110792.patch.ff0595a9c527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110792#discussion_r564022335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hhexen/default.nix b/pkgs/games/hhexen/default.nix
> @@ -0,0 +1,22 @@
> +{ fetchurl, SDL, stdenv }:

```suggestion
{ lib, fetchurl, SDL, stdenv }:
```
