From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[staging]_openjdk17:_17.0.4+8_=E2=86=92_17.0.5+?= =?utf-8?q?8?=
Date: Wed, 16 Nov 2022 19:45:34 +0000
Message-ID: <201364.rc1024439264@nixpkgs.nixlore.dev>
In-Reply-To: <201364.patch.6bd5e60a4072@nixpkgs.nixlore.dev>
References: <201364@nixpkgs.nixlore.dev> <201364.patch.6bd5e60a4072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201364#discussion_r1024439264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/17.nix b/pkgs/development/compilers/openjdk/17.nix
> @@ -11,7 +11,7 @@
>  let
>    version = {
>      feature = "17";
> -    interim = ".0.4";
> +    interim = ".0.5";
>      build = "8";

Why are we not using lib.versions here?
