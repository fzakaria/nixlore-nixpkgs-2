From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonarr: 2.0.0.5344 -> 3.0.5.1144
Date: Thu, 25 Mar 2021 21:16:45 +0000
Message-ID: <115944.rc601845161@nixpkgs.nixlore.dev>
In-Reply-To: <115944.rc593857531@nixpkgs.nixlore.dev>
References: <115944@nixpkgs.nixlore.dev> <115944.rc593857531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115944#discussion_r601845161
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
> @@ -1,30 +1,33 @@
> [...]
> +
>    meta = {
>      description = "Smart PVR for newsgroup and bittorrent users";
>      homepage = "https://sonarr.tv/";
> -    license = lib.licenses.gpl3;
> +    license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ fadenb purcell ];
>      platforms = lib.platforms.all;

Yes, agree.
