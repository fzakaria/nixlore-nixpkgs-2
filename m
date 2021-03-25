From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonarr: 2.0.0.5344 -> 3.0.5.1144
Date: Thu, 25 Mar 2021 13:24:13 +0000
Message-ID: <115944.rc601480812@nixpkgs.nixlore.dev>
In-Reply-To: <115944.rc593857531@nixpkgs.nixlore.dev>
References: <115944@nixpkgs.nixlore.dev> <115944.rc593857531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115944#discussion_r601480812
X-GitHub-Login: andreisergiu98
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

Well it is a mono build so it should work everywhere. It also works on darwin so we should leave it `platforms.all`.
