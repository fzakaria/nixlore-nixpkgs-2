From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall-gui: fix darwin build
Date: Sun, 16 May 2021 11:15:49 +0000
Message-ID: <123215.rc633078479@nixpkgs.nixlore.dev>
In-Reply-To: <123215.patch.9a3a359e1b38@nixpkgs.nixlore.dev>
References: <123215@nixpkgs.nixlore.dev> <123215.patch.9a3a359e1b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123215#discussion_r633078479
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/heimdall/default.nix b/pkgs/tools/misc/heimdall/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, mkDerivation, fetchFromGitHub, cmake, zlib, libusb1
> -, enableGUI ? false, qtbase ? null
> +, enableGUI ? false, qtbase ? null, wrapQtAppsHook ? null

```suggestion
, enableGUI ? false, qtbase, wrapQtAppsHook
```
