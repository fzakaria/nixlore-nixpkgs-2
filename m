From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 10:13:49 +0000
Message-ID: <121780.rc626440842@nixpkgs.nixlore.dev>
In-Reply-To: <121780.patch.9f054b5e1a75@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.patch.9f054b5e1a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626440842
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ftp/taxi/default.nix b/pkgs/applications/networking/ftp/taxi/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
>      description = "The FTP Client that drives you anywhere";
>      homepage    = "https://github.com/Alecaddd/taxi";
>      license     = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ worldofpeace ];
> +    maintainers = with maintainers; [ ];

FTP client, written in Vala. Interesting...
