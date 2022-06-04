From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbolic-preview: 0.0.2 -> 0.0.3
Date: Sat, 04 Jun 2022 16:07:55 +0000
Message-ID: <176259.rc889582445@nixpkgs.nixlore.dev>
In-Reply-To: <176259.rc889580403@nixpkgs.nixlore.dev>
References: <176259@nixpkgs.nixlore.dev> <176259.rc889580403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176259#discussion_r889582445
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/symbolic-preview/default.nix b/pkgs/applications/graphics/symbolic-preview/default.nix
> @@ -1,25 +1,21 @@
> [...]
> -  version = "0.0.2";
> +  version = "0.0.3";
>  
>    src = fetchurl {
> -    url = "https://gitlab.gnome.org/World/design/symbolic-preview/uploads/91fd27bb70553c8d6c3ad2a35446ff6e/symbolic-preview-${version}.tar.xz";
> -    sha256 = "1v8l10ppwbjkrq7nvb0wqc3pid6pd8dqpki3jhmjjkmbd7rpdpkq";
> +    url = "https://gitlab.gnome.org/World/design/symbolic-preview/uploads/df71a2eee9ea0c90b3d146e7286fec42/symbolic-preview-${version}.tar.xz";
> +    sha256 = "08g2sbdb1x5z26mi68nmciq6xwv0chvxw6anj1qdfh7npsg0dm4c";

I intentionally didn't switch to this based on maintainer's feedback in https://github.com/NixOS/nixpkgs/pull/146752#discussion_r759523759.
