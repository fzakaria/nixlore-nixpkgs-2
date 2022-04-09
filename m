From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_[staging]_linux.stdenv:_gcc=5F10_=E2=86=92_gcc?= =?utf-8?q?=5F11?=
Date: Sat, 09 Apr 2022 09:12:07 +0000
Message-ID: <165732.rc846604762@nixpkgs.nixlore.dev>
In-Reply-To: <165732.rc846602319@nixpkgs.nixlore.dev>
References: <165732@nixpkgs.nixlore.dev> <165732.rc846602319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165732#discussion_r846604762
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12137,6 +12138,7 @@ with pkgs;
>        num =
>          if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
>          else if (stdenv.targetPlatform.isAarch64 && stdenv.isDarwin) then 11
> +        else if (stdenv.targetPlatform.isx86_64 && stdenv.isLinux) then 11

I had i686-linux in mind mainly, and the overall complexity of the switch.  Anyway, thanks for explanation.  I'm looking into this.
