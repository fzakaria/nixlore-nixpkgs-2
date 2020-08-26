From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libseccomp: 2.4.3 -> 2.5.0
Date: Wed, 26 Aug 2020 04:05:25 +0000
Message-ID: <96172.rc477020690@nixpkgs.nixlore.dev>
In-Reply-To: <96172.patch.ae3fe4289703@nixpkgs.nixlore.dev>
References: <96172@nixpkgs.nixlore.dev> <96172.patch.ae3fe4289703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96172#discussion_r477020690
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libseccomp/default.nix b/pkgs/development/libraries/libseccomp/default.nix
> @@ -25,13 +25,13 @@ stdenv.mkDerivation rec {
> [...]
> -    license     = licenses.lgpl21;
> -    platforms   = platforms.linux;
> +    homepage = "https://github.com/seccomp/libseccomp";
> +    license = licenses.lgpl21;
> +    platforms = platforms.linux;
>      badPlatforms = [
>        "alpha-linux"
> -      "riscv64-linux" "riscv32-linux"

I only see that they added support for riscv64-linux. (https://github.com/seccomp/libseccomp/blob/5cd9059618a0810ee47c21e6b44c5a876b75e23d/src/arch-riscv64.c) Where do you see riscv32-linux support?
