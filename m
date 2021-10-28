From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jackett: 0.18.925 -> 0.19.147
Date: Thu, 28 Oct 2021 16:16:59 +0000
Message-ID: <143400.rc738552331@nixpkgs.nixlore.dev>
In-Reply-To: <143400.rc738548167@nixpkgs.nixlore.dev>
References: <143400@nixpkgs.nixlore.dev> <143400.rc738548167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143400#discussion_r738552331
X-GitHub-Login: flexagoon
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

Well Jackett only supports AMD64 and ARM. Are you sure that just specifying `linux` will be fine?
