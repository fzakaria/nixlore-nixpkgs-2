From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-iodine: 2019-11-05 -> 2022-07-28
Date: Sun, 23 Apr 2023 19:07:27 +0000
Message-ID: <227788.rc1174629112@nixpkgs.nixlore.dev>
In-Reply-To: <227788.patch.1fba9f5fed5b@nixpkgs.nixlore.dev>
References: <227788@nixpkgs.nixlore.dev> <227788.patch.1fba9f5fed5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227788#discussion_r1174629112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/iodine/default.nix b/pkgs/tools/networking/networkmanager/iodine/default.nix
> @@ -3,28 +3,23 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.gnome.org";
>      owner = "GNOME";
>      repo = "network-manager-iodine";
> -    rev = "2ef0abf089b00a0546f214dde0d45e63f2990b79";
> -    sha256 = "1ps26fr9b1yyafj7lrzf2kmaxb0ipl0mhagch5kzrjdsc5xkajz7";
> +    rev = "8ca3e0dc";

Please use the full hash to reduce the chance of collisions in the future.
