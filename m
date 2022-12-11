From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.14.0 -> 0.15.0
Date: Sun, 11 Dec 2022 16:18:45 +0000
Message-ID: <204476.rc1045259829@nixpkgs.nixlore.dev>
In-Reply-To: <204476.rc1045251557@nixpkgs.nixlore.dev>
References: <204476@nixpkgs.nixlore.dev> <204476.rc1045251557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204476#discussion_r1045259829
X-GitHub-Login: autrimpo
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

Based on the build [here](https://logs.nix.ci/?key=nixos/nixpkgs.204476&attempt_id=9c908613-ec92-4ac8-a11c-b72fc22fe5ae) I assume there is syscall incompatibility.
