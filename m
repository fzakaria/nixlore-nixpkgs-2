From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.14.0 -> 0.15.0
Date: Sun, 11 Dec 2022 15:23:40 +0000
Message-ID: <204476.rc1045251557@nixpkgs.nixlore.dev>
In-Reply-To: <204476.patch.1e7261a27995@nixpkgs.nixlore.dev>
References: <204476@nixpkgs.nixlore.dev> <204476.patch.1e7261a27995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204476#discussion_r1045251557
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -1,45 +1,50 @@
> [...]
>    '';
>  
>    meta = {
>      homepage = "https://github.com/sentriz/gonic";
>      description = "Music streaming server / subsonic server API implementation";
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ Profpatsch ];
> +    platforms = lib.platforms.linux;

Why Linux-only -- was the default value `buildGoModule` sets problematic?
