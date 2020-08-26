From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libseccomp: 2.4.3 -> 2.5.0
Date: Wed, 26 Aug 2020 06:37:54 +0000
Message-ID: <96172.rc477066952@nixpkgs.nixlore.dev>
In-Reply-To: <96172.rc477020690@nixpkgs.nixlore.dev>
References: <96172@nixpkgs.nixlore.dev> <96172.rc477020690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96172#discussion_r477066952
X-GitHub-Login: saschagrunert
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

You're right, I readded the architecture there: https://github.com/NixOS/nixpkgs/pull/96337
