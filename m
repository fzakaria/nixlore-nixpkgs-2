From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zeal:_unstable-2021-12-25_=E2=86=92_unstable-20?= =?utf-8?q?22-10-02?=
Date: Mon, 21 Nov 2022 08:42:53 +0000
Message-ID: <202103.rc1027718704@nixpkgs.nixlore.dev>
In-Reply-To: <202103.patch.b872cd95b090@nixpkgs.nixlore.dev>
References: <202103@nixpkgs.nixlore.dev> <202103.patch.b872cd95b090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202103#discussion_r1027718704
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
> @@ -1,16 +1,31 @@
> [...]
> +}:
>  
> -mkDerivation rec {
> +let
> +  isQt5 = lib.versions.major qtbase.version == "5";
> +in stdenv.mkDerivation rec {
>    pname = "zeal";
>    version = "0.6.999";

We really should bump the version. How about `0.6.20221022` ?
