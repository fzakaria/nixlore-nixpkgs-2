From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komga: add module
Date: Sun, 14 Aug 2022 02:32:47 +0000
Message-ID: <186356.rc945219385@nixpkgs.nixlore.dev>
In-Reply-To: <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
References: <186356@nixpkgs.nixlore.dev> <186356.patch.98fd70a4d54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186356#discussion_r945219385
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +let
> +  cfg = config.services.komga;
> +
> +in {
> +  options = {
> +    services.komga = {
> +      enable = mkEnableOption "Komga is a free and open source comics/mangas media server";

Note that this will be added to the string `Whether to enable`, so `Whether to enable Komga is a free and open source comics/mangas media server` doesn't really make sense.
