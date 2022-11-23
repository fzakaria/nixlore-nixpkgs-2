From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Wed, 23 Nov 2022 02:18:48 +0000
Message-ID: <201579.rc1029970739@nixpkgs.nixlore.dev>
In-Reply-To: <201579.rc1026986839@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.rc1026986839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1029970739
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/asphyxia-core/default.nix b/pkgs/games/asphyxia-core/default.nix
> @@ -0,0 +1,75 @@
> +with import <nixpkgs> { };
> +
> +stdenv.mkDerivation rec {
> +  pname = "asphyxia-core";
> +  version = "1.40";
> +
> +  src = fetchurl {
> +    url = "https://github.com/asphyxia-core/asphyxia-core.github.io/releases/download/v${version}/asphyxia-core-linux-x64.zip";

sadly we can't ; asphyxia doesn't offer source code, but the license is as "free" as a piece of reverse engineered / emulating software can be.
