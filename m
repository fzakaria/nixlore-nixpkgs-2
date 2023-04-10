From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.2 -> 1.14.4
Date: Mon, 10 Apr 2023 19:38:08 +0000
Message-ID: <225556.rc1162023139@nixpkgs.nixlore.dev>
In-Reply-To: <225556.patch.b2cfae920766@nixpkgs.nixlore.dev>
References: <225556@nixpkgs.nixlore.dev> <225556.patch.b2cfae920766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225556#discussion_r1162023139
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
> @@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    src = fetchurl {
>      url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
> -    sha256 = "sha256-ijTb0LZ8Q051mLmOxpCVPQRvDbJuSArq+0bXKuxxZ5k="; # Taken from https://github.com/flatpak/flatpak/releases/
> +    hash = "sha256-ijTb0LZ8Q051mLmOxpCVPQRvDbJuSArq+0bXKuxxZ5k=";

what is this change for exactly?
