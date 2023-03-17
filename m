From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 17 Mar 2023 15:34:38 +0000
Message-ID: <221229.rc1140389169@nixpkgs.nixlore.dev>
In-Reply-To: <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.patch.9ce0e05e0905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1140389169
X-GitHub-Login: Atemu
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

This drv is wildly different to the original to the point where it should be considered separate. Unless the other maintainers opt int, you should probably remove them.

@Profpatsch @oxij
