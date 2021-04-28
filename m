From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdesktop: 2.7.1 -> 2.7.4
Date: Wed, 28 Apr 2021 09:13:02 +0000
Message-ID: <120994.rc621977829@nixpkgs.nixlore.dev>
In-Reply-To: <120994.patch.8aabd8e0d59d@nixpkgs.nixlore.dev>
References: <120994@nixpkgs.nixlore.dev> <120994.patch.8aabd8e0d59d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120994#discussion_r621977829
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -1,8 +1,8 @@
> -{ mkDerivation, lib, fetchurl, fetchpatch, callPackage
> +{ mkDerivation, lib, pkgs, fetchurl, callPackage

```suggestion
{ mkDerivation, lib, fetchurl, writeTextFile, callPackage
```
