From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwbuilder: add wayland support
Date: Mon, 09 May 2022 13:53:23 +0000
Message-ID: <171991.rc868040650@nixpkgs.nixlore.dev>
In-Reply-To: <171991.patch.470c724f83fa@nixpkgs.nixlore.dev>
References: <171991@nixpkgs.nixlore.dev> <171991.patch.470c724f83fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171991#discussion_r868040650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fwbuilder/default.nix b/pkgs/tools/security/fwbuilder/default.nix
> @@ -1,4 +1,18 @@
> -{ stdenv, lib, fetchFromGitHub, cmake, qtbase, wrapQtAppsHook }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, qtbase
> +, wrapQtAppsHook
> +, waylandSupport ? true

```suggestion
```
