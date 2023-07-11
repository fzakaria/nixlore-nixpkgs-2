From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Tue, 11 Jul 2023 04:10:39 +0000
Message-ID: <242764.rc1259150428@nixpkgs.nixlore.dev>
In-Reply-To: <242764.patch.fdcf01569371@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.patch.fdcf01569371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1259150428
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/yaac/default.nix b/pkgs/applications/radio/yaac/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  version = "1.0-beta181";
> +  pname = "YAAC";
> +
> +  src = fetchurl {
> +    url = "https://www.ka2ddo.org/ka2ddo/YAAC.zip";
> +    sha256 = "564071bb51fb4a91850ff53ff7d0c9477c1715d7b11eed9e97c89ead9df7332b";

Please use SRI hash here.
> Nixpkgs contributors are currently recommended to use hash.

https://nixos.org/manual/nixpkgs/stable/#fetchurl
