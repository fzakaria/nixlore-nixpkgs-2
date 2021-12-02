From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-geoip: init at 202112090029
Date: Thu, 02 Dec 2021 00:28:17 +0000
Message-ID: <147010.rc760674095@nixpkgs.nixlore.dev>
In-Reply-To: <147010.rc760659164@nixpkgs.nixlore.dev>
References: <147010@nixpkgs.nixlore.dev> <147010.rc760659164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147010#discussion_r760674095
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/v2ray-geoip/default.nix b/pkgs/data/misc/v2ray-geoip/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

However this approach makes it hard to do things like `nix-prefetch-url`
