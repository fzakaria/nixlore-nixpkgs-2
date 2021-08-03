From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/misc: replace name with pname&version
Date: Tue, 03 Aug 2021 11:30:36 +0000
Message-ID: <132359.rc681672753@nixpkgs.nixlore.dev>
In-Reply-To: <132359.patch.1450bc80fbd2@nixpkgs.nixlore.dev>
References: <132359@nixpkgs.nixlore.dev> <132359.patch.1450bc80fbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132359#discussion_r681672753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/odroid-xu3-bootloader/default.nix b/pkgs/tools/misc/odroid-xu3-bootloader/default.nix
> @@ -1,7 +1,8 @@
>  { stdenv, lib, fetchFromGitHub, coreutils, ubootOdroidXU3, runtimeShell }:
>  
>  stdenv.mkDerivation {
> -  name = "odroid-xu3-bootloader-2015-12-04";
> +  pname = "odroid-xu3-bootloader";
> +  version = "2015-12-04";

```suggestion
  version = "unstable-2015-12-04";
```
