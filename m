From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_adminer:_4.8.0_=E2=86=92_4.8.1?=
Date: Fri, 14 May 2021 10:02:44 +0000
Message-ID: <122963.rc632423483@nixpkgs.nixlore.dev>
In-Reply-To: <122963.patch.73125cd7ce7b@nixpkgs.nixlore.dev>
References: <122963@nixpkgs.nixlore.dev> <122963.patch.73125cd7ce7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122963#discussion_r632423483
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adminer/default.nix b/pkgs/servers/adminer/default.nix
> @@ -1,7 +1,7 @@
> -{ lib, stdenv, fetchurl, php }:
> +{ lib, stdenv, fetchurl, php, nix-update-script }:
>  
>  stdenv.mkDerivation rec {
> -  version = "4.8.0";
> +  version = "4.8.1";

You forgot to update the checksum:


```
warning: skipping suspicious writable file '/nix/store/9glgw7rf2j1x87fgk0k4ffvl93mpgmwg-adminer-4.8.1.tar.gz'
error: hash mismatch in fixed-output derivation '/nix/store/nh3y19w0sq20vi3zf69xd6z8lv44d093-adminer-4.8.1.tar.gz.drv':
         specified: sha256-T2LEUoIbFrMta+wP7PNci0QkFYrJZmWP3RP/JzgqUoc=
            got:    sha256-2rkNq79sc5RBFxWuiaSlpWr0rwrnEFlnW1WcoxjoP2M
```
