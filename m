From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 18:10:20 +0000
Message-ID: <206421.rc1051025558@nixpkgs.nixlore.dev>
In-Reply-To: <206421.rc1050995599@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev> <206421.rc1050995599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051025558
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocm-thunk/default.nix b/pkgs/development/libraries/rocm-thunk/default.nix
> @@ -2,15 +2,17 @@
>  , stdenv
>  , fetchFromGitHub
>  , rocmUpdateScript
> +, pkgconfig
>  , cmake
> -, pkg-config

(Why was it changed in the first place, anyways? Did some other package in Nixpkgs still use `pkgconfig` and you copied from it or something?)
