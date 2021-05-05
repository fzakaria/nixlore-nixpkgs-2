From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 10:14:38 +0000
Message-ID: <121780.rc626441307@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.9f054b5e1a75@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.9f054b5e1a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626441307
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/celluloid/default.nix b/pkgs/applications/video/celluloid/default.nix
> @@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = "https://github.com/celluloid-player/celluloid";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ worldofpeace ];
> +    maintainers = with maintainers; [ ];

MPV frontend? I want it!
