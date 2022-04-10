From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch certificate CN verification
Date: Sun, 10 Apr 2022 07:00:16 +0000
Message-ID: <167993.rc846726198@nixpkgs.nixlore.dev>
In-Reply-To: <167993.rc846632865@nixpkgs.nixlore.dev>
References: <167993@nixpkgs.nixlore.dev> <167993.rc846632865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167993#discussion_r846726198
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./7.79.1-darwin-no-systemconfiguration.patch
> +    ./7.82.0-openssl-fix-CN-check.patch

gador [replied](https://github.com/NixOS/nixpkgs/pull/167993#pullrequestreview-937132247):

> Not possible. Curl needs to be build for fetchpatch. This will cause an infinite recusion.
> There is a comment about that above the patch line.

For those looking for that comment, it's (_way_ above) on lines 29–32 of `pkgs/tools/networking/curl/default.nix`.

> This is correct as it is.

:+1:
