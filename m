From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: init at 0.4.3
Date: Tue, 20 Jun 2023 02:59:55 +0000
Message-ID: <238657.rc1234680202@nixpkgs.nixlore.dev>
In-Reply-To: <238657.patch.b1c681c99f9d@nixpkgs.nixlore.dev>
References: <238657@nixpkgs.nixlore.dev> <238657.patch.b1c681c99f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238657#discussion_r1234680202
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  libtool,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "libtickit";
> +  version = "0.4.3";
> +
> +  src = fetchzip {
> +    url = "https://www.leonerd.org.uk/code/libtickit/libtickit-${version}.tar.gz";

This mirror could be useful for future update.
https://github.com/leonerd/libtickit
