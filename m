From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttfb: init at 1.6.0
Date: Thu, 26 Jan 2023 17:39:09 +0000
Message-ID: <212636.rc1088151472@nixpkgs.nixlore.dev>
In-Reply-To: <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
References: <212636@nixpkgs.nixlore.dev> <212636.patch.89bd9fcc57e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212636#discussion_r1088151472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ttfb/default.nix b/pkgs/development/tools/ttfb/default.nix
> @@ -0,0 +1,36 @@
> +{ fetchCrate, rustPlatform, lib, pkg-config, openssl }:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "ttfb";
> +  version = "1.6.0";
> +
> +  cargoSha256 = "sha256-ayyYrrFDVOYVjVo5TLaRn2mvmywe5BjQ7kRVV2r0iK8=";

Nit: normally we would move cargoSha256 after src but that's only stylistic.
