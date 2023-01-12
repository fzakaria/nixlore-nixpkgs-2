From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capitaine-cursors-themed: init at r5
Date: Thu, 12 Jan 2023 20:26:25 +0000
Message-ID: <210419.rc1068621535@nixpkgs.nixlore.dev>
In-Reply-To: <210419.patch.1d852d7bcd6c@nixpkgs.nixlore.dev>
References: <210419@nixpkgs.nixlore.dev> <210419.patch.1d852d7bcd6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210419#discussion_r1068621535
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/capitaine-cursors-themed/default.nix b/pkgs/data/icons/capitaine-cursors-themed/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, stdenvNoCC
> +, fetchzip
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "capitaine-cursors-themed";
> +  version = "5";
> +  src = fetchzip {

I remember the people like to use fetchzip directly, instead of calling mkDerivation.

You can look for examples in `data/fonts`.
