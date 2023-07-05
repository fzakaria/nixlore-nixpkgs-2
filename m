From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord: 4.2.0 -> 4.3.0, add updateScript
Date: Wed, 05 Jul 2023 01:51:03 +0000
Message-ID: <240974.rc1252457964@nixpkgs.nixlore.dev>
In-Reply-To: <240974.rc1252175283@nixpkgs.nixlore.dev>
References: <240974@nixpkgs.nixlore.dev> <240974.rc1252175283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240974#discussion_r1252457964
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/default.nix
> @@ -11,6 +12,10 @@ webcord.overrideAttrs (old: {
>      })
>    ];
>  
> +  # Webcord has updated to electron 25, but that causes a segfault
> +  # when launching webcord-vencord on wayland, so downgrade it for now.
> +  electron_25 = electron_24;

wups I always make this mistake will fix
