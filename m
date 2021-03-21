From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sun, 21 Mar 2021 03:53:31 +0000
Message-ID: <95831.rc598216143@nixpkgs.nixlore.dev>
In-Reply-To: <95831.r616980302@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.r616980302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r598216143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/server.nix b/pkgs/applications/editors/rstudio/server.nix
> @@ -0,0 +1,145 @@
> +{ lib, mkDerivation, fetchurl, fetchpatch, fetchFromGitHub, makeDesktopItem, cmake, boost, zlib
> +, openssl, R, qtbase, qtxmlpatterns, qtsensors, qtwebengine, qtwebchannel
> +, libuuid, hunspellDicts, unzip, ant, jdk, gnumake, makeWrapper, pandoc
> +, llvmPackages, readline6, pam
> +}:
> +
> +with lib;

```suggestion
```

please use lib where required.
