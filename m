From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonarr: 2.0.0.5344 -> 3.0.5.1144
Date: Sun, 14 Mar 2021 07:39:59 +0000
Message-ID: <115944.rc593857531@nixpkgs.nixlore.dev>
In-Reply-To: <115944.patch.bdbb07ad6b31@nixpkgs.nixlore.dev>
References: <115944@nixpkgs.nixlore.dev> <115944.patch.bdbb07ad6b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115944#discussion_r593857531
X-GitHub-Login: tomberek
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

perhaps? I'm not a regular user nor have tested. Not sure if the source url is actually restricting the valid platforms. Feel free to close if this is not true or not needed
```suggestion
    platforms = lib.platforms.linux;
```
