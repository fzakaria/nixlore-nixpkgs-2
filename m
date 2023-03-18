From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 18 Mar 2023 12:46:45 +0000
Message-ID: <221229.rc1141013088@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1140389169@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1140389169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1141013088
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -211,6 +277,6 @@ buildPythonApplication rec {
>      '';
>      license = licenses.agpl3Plus;
>      platforms = platforms.mesaPlatforms;
> -    maintainers = with maintainers; [ oxij Profpatsch ];
> +    maintainers = with maintainers; [ oxij Profpatsch euank ];

I'll wait to hear from them.
Even though the derivation is different, that doesn't seem a reason to drop em unless they want to be dropped.
