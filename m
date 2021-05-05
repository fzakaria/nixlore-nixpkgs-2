From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 10:10:41 +0000
Message-ID: <121780.rc626438953@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.9f054b5e1a75@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.9f054b5e1a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626438953
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fondo/default.nix b/pkgs/applications/graphics/fondo/default.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
>      description = "Find the most beautiful wallpapers for your desktop";
>      homepage = "https://github.com/calo001/fondo";
>      license = licenses.agpl3Plus;
> -    maintainers = with maintainers; [ worldofpeace ];
> +    maintainers = with maintainers; [ ];

I wanna catch this.
