From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldid: init at 2.1.5
Date: Tue, 21 Mar 2023 16:09:12 +0000
Message-ID: <195467.rc1143646641@nixpkgs.nixlore.dev>
In-Reply-To: <195467.patch.2b0dc508d7b5@nixpkgs.nixlore.dev>
References: <195467@nixpkgs.nixlore.dev> <195467.patch.2b0dc508d7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195467#discussion_r1143646641
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ldid/default.nix b/pkgs/development/tools/ldid/default.nix
> @@ -0,0 +1,67 @@
> +{ lib
> +, stdenv
> +, callPackage
> +, fetchgit
> +, libplist
> +, libxml2
> +, openssl_1_1

why does this explicitly use `openssl_1_1`? seems to build just fine with `openssl`.
