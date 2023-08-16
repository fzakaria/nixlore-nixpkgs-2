From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmospwd: init at 5.1
Date: Wed, 16 Aug 2023 09:17:41 +0000
Message-ID: <249457.rc1295617306@nixpkgs.nixlore.dev>
In-Reply-To: <249457.patch.0c9a9ae6498c@nixpkgs.nixlore.dev>
References: <249457@nixpkgs.nixlore.dev> <249457.patch.0c9a9ae6498c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249457#discussion_r1295617306
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cmospwd/default.nix b/pkgs/tools/security/cmospwd/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, fetchurl, stdenv }:

One per line will keep the diff readable in the future.

```suggestion
{ lib
, fetchurl
, stdenv
):
```
