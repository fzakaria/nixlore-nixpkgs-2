From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dhcpcd: 8.1.4 -> 9.4.1, module updates, enable privsep
Date: Tue, 30 Nov 2021 18:35:47 +0000
Message-ID: <147516.rc759557929@nixpkgs.nixlore.dev>
In-Reply-To: <147516.patch.0cb8669638ee@nixpkgs.nixlore.dev>
References: <147516@nixpkgs.nixlore.dev> <147516.patch.0cb8669638ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147516#discussion_r759557929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
> @@ -1,15 +1,22 @@
> -{ lib, stdenv, fetchurl, fetchpatch, pkg-config, udev, runtimeShellPackage,
> -runtimeShell }:
> +{ lib
> +, stdenv
> +, fetchurl
> +, fetchpatch

```suggestion
```
unused
