From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roccat-tools: Fix udev rules
Date: Wed, 24 Aug 2022 17:34:29 +0000
Message-ID: <168463.rc954090889@nixpkgs.nixlore.dev>
In-Reply-To: <168463.patch.b713dce20128@nixpkgs.nixlore.dev>
References: <168463@nixpkgs.nixlore.dev> <168463.patch.b713dce20128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168463#discussion_r954090889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/roccat-tools/default.nix b/pkgs/os-specific/linux/roccat-tools/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, stdenv, fetchurl, cmake, pkg-config, gettext
> +{ lib, pkgs, stdenv, fetchurl, cmake, pkg-config, gettext

```suggestion
{ lib, stdenv, fetchurl, cmake, pkg-config, gettext
```
