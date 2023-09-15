From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.1
Date: Fri, 15 Sep 2023 20:05:32 +0000
Message-ID: <255017.rc1327733335@nixpkgs.nixlore.dev>
In-Reply-To: <255017.rc1327493319@nixpkgs.nixlore.dev>
References: <255017@nixpkgs.nixlore.dev> <255017.rc1327493319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255017#discussion_r1327733335
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/zephyr-sdk/default.nix b/pkgs/development/embedded/zephyr-sdk/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +}:
> +stdenv.mkDerivation (finalAttrs: {

I'll add it; seems like a lot of packages have it, but am curious as to why? Do you happen to know? :)
