From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-geoip: init at 202112090029
Date: Thu, 02 Dec 2021 00:30:10 +0000
Message-ID: <147010.rc760674737@nixpkgs.nixlore.dev>
In-Reply-To: <147010.rc760659164@nixpkgs.nixlore.dev>
References: <147010@nixpkgs.nixlore.dev> <147010.rc760659164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147010#discussion_r760674737
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/v2ray-geoip/default.nix b/pkgs/data/misc/v2ray-geoip/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

Why? `nix-prefetch-url https://github.com/v2fly/geoip/releases/download/202111250029/geoip.dat`
