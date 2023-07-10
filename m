From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2kart: 1.3 -> 1.6
Date: Mon, 10 Jul 2023 01:34:13 +0000
Message-ID: <242537.rc1257609726@nixpkgs.nixlore.dev>
In-Reply-To: <242537.rc1257571504@nixpkgs.nixlore.dev>
References: <242537@nixpkgs.nixlore.dev> <242537.rc1257571504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242537#discussion_r1257609726
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/srb2kart/default.nix b/pkgs/games/srb2kart/default.nix
> @@ -50,39 +73,46 @@ in stdenv.mkDerivation rec {
> [...]
> +
> +    copyDesktopItems
> +
> +    cp ../srb2.png $out/share/pixmaps/srb2kart.png
> +    cp ../srb2.png $out/share/icons/srb2kart.png
> +
> +    cp bin/srb2kart $out/bin/srb2kart
> +    wrapProgram $out/bin/srb2kart --set SRB2WADDIR "${finalAttrs.assets}/share/srb2kart"

Changed
