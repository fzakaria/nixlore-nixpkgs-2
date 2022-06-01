From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2022.5.5 -> 2022.6.0
Date: Wed, 01 Jun 2022 20:30:01 +0000
Message-ID: <175759.rc887271645@nixpkgs.nixlore.dev>
In-Reply-To: <175759.patch.654ae85a585b@nixpkgs.nixlore.dev>
References: <175759@nixpkgs.nixlore.dev> <175759.patch.654ae85a585b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175759#discussion_r887271645
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -3103,6 +3137,9 @@
>        aioftp
>        ha-ffmpeg
>      ];
> +    "yolink" = ps: with ps; [
> +      aiohttp-cors
> +    ]; # missing inputs: yolink-api

#175834

Last one for today.
