From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_[staging]_stdenv:_gcc=5F11_=E2=86=92_gcc=5F12?=
Date: Mon, 09 Jan 2023 15:53:40 +0000
Message-ID: <206907.rc1064797180@nixpkgs.nixlore.dev>
In-Reply-To: <206907.patch.0cf5d85f0cc5@nixpkgs.nixlore.dev>
References: <206907@nixpkgs.nixlore.dev> <206907.patch.0cf5d85f0cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206907#discussion_r1064797180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
> @@ -29,7 +29,10 @@ stdenv.mkDerivation rec {
>      "iasl"
>    ];
>  
> -  NIX_CFLAGS_COMPILE = "-O3";
> +  NIX_CFLAGS_COMPILE = [

and here
