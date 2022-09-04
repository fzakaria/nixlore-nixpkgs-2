From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: add patch for CVE-2022-39028
Date: Sun, 04 Sep 2022 17:34:13 +0000
Message-ID: <189586.rc962346292@nixpkgs.nixlore.dev>
In-Reply-To: <189586.rc962342359@nixpkgs.nixlore.dev>
References: <189586@nixpkgs.nixlore.dev> <189586.rc962342359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189586#discussion_r962346292
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
> @@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
>    patches = [
>      # https://git.congatec.com/yocto/meta-openembedded/commit/3402bfac6b595c622e4590a8ff5eaaa854e2a2a3
>      ./inetutils-1_9-PATH_PROCNET_DEV.patch
> +    # https://sources.debian.org/data/main/i/inetutils/2%3A2.3-5/debian/patches/inetutils-telnetd-EC_EL_null_deref.patch

:thinking: Quite so. I think I simply assumed it was because of the existence of the previous patch...
