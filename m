From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Tue, 23 Aug 2022 22:59:14 +0000
Message-ID: <187960.rc953174659@nixpkgs.nixlore.dev>
In-Reply-To: <187960.rc953172677@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.rc953172677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r953174659
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -1,39 +1,69 @@
> [...]
>  
>    meta = with lib; {
> -    description = "A Native GUI Epic Games Launcher for Linux, Windows and Mac";
> +    description = "A Native GOG and Epic Games Launcher for Linux, Windows and Mac";
>      homepage = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher";
>      license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ wolfangaukang ];
> +    maintainers = with maintainers; [ wolfangaukang aidalgol ];

Sure thing, in fact I would thank you for the effort of complementing this package with a decent wrapper. I do not play games on my PC anymore, so I can't find any other reason to maintain this package.
