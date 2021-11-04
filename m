From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackett: 0.18.925 -> 0.19.147
Date: Thu, 04 Nov 2021 21:59:18 +0000
Message-ID: <143400.rc743232659@nixpkgs.nixlore.dev>
In-Reply-To: <143400.rc738548167@nixpkgs.nixlore.dev>
References: <143400@nixpkgs.nixlore.dev> <143400.rc738548167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143400#discussion_r743232659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
> @@ -1,30 +1,82 @@
> [...]
>    meta = with lib; {
>      description = "API Support for your favorite torrent trackers";
>      homepage = "https://github.com/Jackett/Jackett/";
>      license = licenses.gpl2Only;
> -    maintainers = with maintainers; [ edwtjo nyanloutre purcell ];
> -    platforms = platforms.all;
> +    maintainers = with maintainers; [ edwtjo nyanloutre purcell flexagoon ];
> +    platforms = with platforms; [ "x86_64-linux" "aarch64-linux" "armv7a-linux" "armv7l-linux" "x86_64-darwin" ];

It should be ``platforms.linux``.
