From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_11: 2.11.0 -> 2.11.1
Date: Thu, 01 Dec 2022 18:51:16 +0000
Message-ID: <203818.rc1037459155@nixpkgs.nixlore.dev>
In-Reply-To: <203818.rc1037457749@nixpkgs.nixlore.dev>
References: <203818@nixpkgs.nixlore.dev> <203818.rc1037457749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203818#discussion_r1037459155
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -106,8 +106,8 @@ in lib.makeExtensible (self: {
> [...]
>    nix_2_11 = common {
> -    version = "2.11.0";
> -    sha256 = "sha256-9+rpYzI+SmxJn+EbYxjGv68Ucp22bdFUSy/4LkHkkDQ=";
> +    version = "2.11.1";
> +    sha256 = "sha256-qCV65kw09AG+EkdchDPq7RoeBznX0Q6Qa4yzPqobdOk=";
>      patches = [
>        ./patches/flaky-tests.patch
>        (fetchpatch {

The patch still applies.   EDIT: and even time-wise it seems significantly newer than the release.
