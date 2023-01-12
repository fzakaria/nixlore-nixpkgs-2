From: "Math-42" <Math-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capitaine-cursors-themed: init at r5
Date: Thu, 12 Jan 2023 20:56:14 +0000
Message-ID: <210419.rc1068645471@nixpkgs.nixlore.dev>
In-Reply-To: <210419.rc1068621535@nixpkgs.nixlore.dev>
References: <210419@nixpkgs.nixlore.dev> <210419.rc1068621535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210419#discussion_r1068645471
X-GitHub-Login: Math-42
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

I think it's done, can you review it again?
